import 'package:health/health.dart';

class HealthConnectDataSource {
  HealthConnectDataSource({Health? health}) : _health = health ?? Health();

  final Health _health;
  bool _isConfigured = false;

  static const List<HealthDataType> readTypes = [
    HealthDataType.STEPS,
    HealthDataType.SLEEP_ASLEEP,
    HealthDataType.HEART_RATE,
  ];

  static const List<HealthDataAccess> readPermissions = [
    HealthDataAccess.READ,
    HealthDataAccess.READ,
    HealthDataAccess.READ,
  ];

  Future<bool> requestReadPermissions() async {
    await _ensureConfigured();

    if (!(await _health.isHealthConnectAvailable())) {
      await _health.installHealthConnect();
      return false;
    }

    final requestResult = await _health.requestAuthorization(
      readTypes,
      permissions: readPermissions,
    );

    return requestResult;
  }

  Future<List<HealthDataPoint>> fetchPoints({
    required DateTime start,
    required DateTime end,
  }) async {
    await _ensureConfigured();

    return _health.getHealthDataFromTypes(
      startTime: start,
      endTime: end,
      types: readTypes,
    );
  }

  Future<void> _ensureConfigured() async {
    if (_isConfigured) {
      return;
    }

    await _health.configure();
    _isConfigured = true;
  }
}
