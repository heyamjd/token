import 'dart:math';

import 'package:geolocator/geolocator.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/utils/date_time_x.dart';
import '../../domain/entities/environment_snapshot.dart';
import '../../domain/repositories/environment_repository.dart';
import '../datasources/google_air_quality_service.dart';

class EnvironmentRepositoryImpl implements EnvironmentRepository {
  EnvironmentRepositoryImpl({
    required this.airQualityService,
    required this.database,
  });

  final GoogleAirQualityService airQualityService;
  final AppDatabase database;

  @override
  Future<EnvironmentSnapshot> fetchCurrentEnvironment() async {
    final permission = await _ensureLocationPermission();
    if (permission == LocationPermission.deniedForever ||
        permission == LocationPermission.denied) {
      throw StateError('Location permission is required for hyper-local AQI.');
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
      ),
    );

    final payload = await airQualityService.fetchCurrentConditions(
      latitude: position.latitude,
      longitude: position.longitude,
    );

    final safetyScore = _computeSafetyScore(payload.aqi, payload.humidity);

    final snapshot = EnvironmentSnapshot(
      observedAt: DateTime.now(),
      aqi: payload.aqi,
      humidity: payload.humidity,
      latitude: position.latitude,
      longitude: position.longitude,
      safetyScore: safetyScore,
    );

    await database.insertEnvironmentReading(
      observedAt: snapshot.observedAt,
      aqi: snapshot.aqi,
      humidity: snapshot.humidity,
      latitude: snapshot.latitude,
      longitude: snapshot.longitude,
      safetyScore: snapshot.safetyScore,
    );

    return snapshot;
  }

  @override
  Future<List<EnvironmentSnapshot>> getRecentEnvironment({int days = 7}) async {
    final fromDate = DateTime.now().startOfDay.subtract(
      Duration(days: max(0, days - 1)),
    );

    final rows = await database.getEnvironmentReadingsSince(fromDate);
    return rows
        .map(
          (row) => EnvironmentSnapshot(
            observedAt: row.observedAt,
            aqi: row.aqi,
            humidity: row.humidity,
            latitude: row.latitude,
            longitude: row.longitude,
            safetyScore: row.safetyScore,
          ),
        )
        .toList(growable: false);
  }

  Future<LocationPermission> _ensureLocationPermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw StateError('Location services are disabled.');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return permission;
  }

  int _computeSafetyScore(int aqi, double humidity) {
    final aqiPenalty = min(100.0, aqi.clamp(0, 250) / 2.5);
    final humidityPenalty = (humidity - 45).abs().clamp(0, 35);

    final score = 100 - aqiPenalty - humidityPenalty;
    return score.round().clamp(0, 100);
  }
}
