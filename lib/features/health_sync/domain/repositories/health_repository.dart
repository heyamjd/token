import '../entities/daily_health_data.dart';

abstract class HealthRepository {
  Future<void> requestPermissions();

  Future<DailyHealthData> fetchDailyHealthData({required DateTime day});

  Future<void> syncDay({required DateTime day});

  Future<List<DailyHealthData>> getRecentHealthData({int days = 7});
}
