import 'package:dio/dio.dart';

import '../../../../app/config/app_config.dart';

class AirQualityPayload {
  const AirQualityPayload({
    required this.aqi,
    required this.humidity,
    required this.category,
  });

  final int aqi;
  final double humidity;
  final String category;
}

class GoogleAirQualityService {
  GoogleAirQualityService(this._dio);

  static const String _endpoint =
      'https://airquality.googleapis.com/v1/currentConditions:lookup';

  final Dio _dio;

  Future<AirQualityPayload> fetchCurrentConditions({
    required double latitude,
    required double longitude,
  }) async {
    if (!AppConfig.hasGoogleAirQualityApiKey) {
      throw StateError(
        'Missing GOOGLE_AIR_QUALITY_API_KEY. Pass it with --dart-define.',
      );
    }

    final response = await _dio.post<Map<String, dynamic>>(
      '$_endpoint?key=${AppConfig.googleAirQualityApiKey}',
      data: {
        'location': {'latitude': latitude, 'longitude': longitude},
        'languageCode': 'en',
      },
    );

    final data = response.data ?? <String, dynamic>{};
    final index = _firstMap(data['indexes']);
    final weather = _asMap(data['weatherConditions']);

    final aqi = _toInt(index['aqi']) ?? _toInt(data['aqi']) ?? 0;
    final humidity = _toDouble(weather['humidity']) ?? 0.0;
    final category = (index['category'] ?? 'unknown').toString();

    return AirQualityPayload(aqi: aqi, humidity: humidity, category: category);
  }

  Map<String, dynamic> _firstMap(dynamic value) {
    if (value is List &&
        value.isNotEmpty &&
        value.first is Map<String, dynamic>) {
      return value.first as Map<String, dynamic>;
    }
    return <String, dynamic>{};
  }

  Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return <String, dynamic>{};
  }

  int? _toInt(dynamic value) {
    if (value is num) {
      return value.round();
    }
    return int.tryParse(value?.toString() ?? '');
  }

  double? _toDouble(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }
    return double.tryParse(value?.toString() ?? '');
  }
}
