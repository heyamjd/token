class EnvironmentSnapshot {
  const EnvironmentSnapshot({
    required this.observedAt,
    required this.aqi,
    required this.humidity,
    required this.latitude,
    required this.longitude,
    required this.safetyScore,
  });

  final DateTime observedAt;
  final int aqi;
  final double humidity;
  final double latitude;
  final double longitude;
  final int safetyScore;
}
