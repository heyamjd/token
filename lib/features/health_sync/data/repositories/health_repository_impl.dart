import 'dart:math';

import 'package:health/health.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/utils/date_time_x.dart';
import '../../domain/entities/daily_health_data.dart';
import '../../domain/repositories/health_repository.dart';
import '../datasources/health_connect_data_source.dart';

class HealthRepositoryImpl implements HealthRepository {
  HealthRepositoryImpl({required this.dataSource, required this.database});

  final HealthConnectDataSource dataSource;
  final AppDatabase database;

  @override
  Future<void> requestPermissions() async {
    final granted = await dataSource.requestReadPermissions();
    if (!granted) {
      throw StateError(
        'Health Connect permissions were not granted for steps, sleep, and heart rate.',
      );
    }
  }

  @override
  Future<DailyHealthData> fetchDailyHealthData({required DateTime day}) async {
    final start = day.startOfDay;
    final end = day.endOfDay;

    final points = await dataSource.fetchPoints(start: start, end: end);
    final deduplicatedPoints = _deduplicateBySource(points);

    return _aggregate(day: start, points: deduplicatedPoints);
  }

  @override
  Future<void> syncDay({required DateTime day}) async {
    final dailyData = await fetchDailyHealthData(day: day);

    await database.upsertDailyHealthRecord(
      day: dailyData.day,
      steps: dailyData.steps,
      sleepHours: dailyData.sleepHours,
      averageHeartRate: dailyData.averageHeartRate,
      restingHeartRate: dailyData.restingHeartRate,
      sampleCount: dailyData.sampleCount,
    );
  }

  @override
  Future<List<DailyHealthData>> getRecentHealthData({int days = 7}) async {
    final fromDate = DateTime.now().startOfDay.subtract(
      Duration(days: max(0, days - 1)),
    );

    final rows = await database.getHealthRecordsSince(fromDate);
    return rows
        .map(
          (row) => DailyHealthData(
            day: row.day,
            steps: row.steps,
            sleepHours: row.sleepHours,
            averageHeartRate: row.averageHeartRate,
            restingHeartRate: row.restingHeartRate,
            sampleCount: row.sampleCount,
          ),
        )
        .toList(growable: false);
  }

  List<HealthDataPoint> _deduplicateBySource(List<HealthDataPoint> points) {
    final deduplicated = <String, HealthDataPoint>{};

    for (final point in points) {
      final key = _deduplicationKey(point);
      final existing = deduplicated[key];

      if (existing == null) {
        deduplicated[key] = point;
        continue;
      }

      final currentPriority = _sourcePriority(point.sourceName);
      final existingPriority = _sourcePriority(existing.sourceName);

      if (currentPriority >= existingPriority) {
        deduplicated[key] = point;
      }
    }

    return deduplicated.values.toList(growable: false);
  }

  String _deduplicationKey(HealthDataPoint point) {
    final numericValue = _extractNumericValue(point.value) ?? 0;

    return [
      point.type.name,
      point.dateFrom.millisecondsSinceEpoch,
      point.dateTo.millisecondsSinceEpoch,
      numericValue.toStringAsFixed(4),
    ].join('|');
  }

  int _sourcePriority(String sourceName) {
    final normalized = sourceName.toLowerCase();

    if (normalized.contains('google fit')) {
      return 5;
    }
    if (normalized.contains('health connect')) {
      return 4;
    }
    if (normalized.contains('samsung')) {
      return 3;
    }
    if (normalized.contains('noisefit')) {
      return 2;
    }

    return 1;
  }

  DailyHealthData _aggregate({
    required DateTime day,
    required List<HealthDataPoint> points,
  }) {
    var totalSteps = 0;
    var sleepMinutes = 0;
    final heartRates = <double>[];
    final sourceCounts = <String, int>{};

    for (final point in points) {
      final source =
          point.sourceName.trim().isEmpty ? 'unknown' : point.sourceName.trim();
      sourceCounts.update(source, (count) => count + 1, ifAbsent: () => 1);

      if (point.type == HealthDataType.STEPS) {
        final value = _extractNumericValue(point.value);
        if (value != null) {
          totalSteps += value.round();
        }
        continue;
      }

      if (point.type == HealthDataType.HEART_RATE) {
        final value = _extractNumericValue(point.value);
        if (value != null && value > 0) {
          heartRates.add(value);
        }
        continue;
      }

      if (point.type.name.contains('SLEEP')) {
        sleepMinutes += point.dateTo.difference(point.dateFrom).inMinutes;
      }
    }

    final averageHeartRate =
        heartRates.isEmpty
            ? 0.0
            : heartRates.reduce((a, b) => a + b) / heartRates.length;
    final restingHeartRate =
        heartRates.isEmpty ? 0.0 : heartRates.reduce(min).toDouble();

    return DailyHealthData(
      day: day,
      steps: totalSteps,
      sleepHours: sleepMinutes / 60,
      averageHeartRate: averageHeartRate,
      restingHeartRate: restingHeartRate,
      sampleCount: points.length,
      sourceCounts: sourceCounts,
    );
  }

  double? _extractNumericValue(HealthValue value) {
    if (value is NumericHealthValue) {
      return value.numericValue.toDouble();
    }

    final parsed = double.tryParse(value.toString());
    if (parsed != null) {
      return parsed;
    }

    try {
      final dynamicValue = value as dynamic;
      final numeric = dynamicValue.numericValue;
      if (numeric is num) {
        return numeric.toDouble();
      }
    } catch (_) {
      return null;
    }

    return null;
  }
}
