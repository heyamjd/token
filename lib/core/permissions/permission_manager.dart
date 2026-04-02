import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

class PermissionRequestResult {
  const PermissionRequestResult({
    required this.runtimePermissionsGranted,
    required this.healthPermissionsGranted,
    this.deniedRuntimePermissions = const [],
  });

  final bool runtimePermissionsGranted;
  final bool healthPermissionsGranted;
  final List<ph.Permission> deniedRuntimePermissions;

  bool get allGranted => runtimePermissionsGranted && healthPermissionsGranted;
}

class PermissionManager {
  PermissionManager({Health? health}) : _health = health ?? Health();

  final Health _health;
  bool _isConfigured = false;

  static const List<HealthDataType> _healthTypes = [
    HealthDataType.STEPS,
    HealthDataType.SLEEP_ASLEEP,
    HealthDataType.HEART_RATE,
  ];

  static const List<HealthDataAccess> _healthPermissions = [
    HealthDataAccess.READ,
    HealthDataAccess.READ,
    HealthDataAccess.READ,
  ];

  Future<PermissionRequestResult> requestAllRequiredPermissions() async {
    final runtimeResult = await _requestRuntimePermissions();
    final runtimeGranted = runtimeResult.entries.every(
      (entry) => entry.value.isGranted,
    );

    if (!runtimeGranted) {
      return PermissionRequestResult(
        runtimePermissionsGranted: false,
        healthPermissionsGranted: false,
        deniedRuntimePermissions: runtimeResult.entries
            .where((entry) => !entry.value.isGranted)
            .map((entry) => entry.key)
            .toList(growable: false),
      );
    }

    final healthGranted = await requestHealthConnectPermissions();
    return PermissionRequestResult(
      runtimePermissionsGranted: true,
      healthPermissionsGranted: healthGranted,
    );
  }

  Future<bool> requestHealthConnectPermissions() async {
    await _ensureConfigured();

    final isAvailable = await _health.isHealthConnectAvailable();
    if (!isAvailable) {
      await _health.installHealthConnect();
      return false;
    }

    final hasPermissionsResult = await _health.hasPermissions(
      _healthTypes,
      permissions: _healthPermissions,
    );

    final hasPermissions =
        hasPermissionsResult is bool ? hasPermissionsResult : false;
    if (hasPermissions) {
      return true;
    }

    final requestResult = await _health.requestAuthorization(
      _healthTypes,
      permissions: _healthPermissions,
    );

    return requestResult;
  }

  Future<Map<ph.Permission, ph.PermissionStatus>> _requestRuntimePermissions() {
    return <ph.Permission>[
      ph.Permission.activityRecognition,
      ph.Permission.locationWhenInUse,
      ph.Permission.notification,
    ].request();
  }

  Future<void> _ensureConfigured() async {
    if (_isConfigured) {
      return;
    }

    await _health.configure();
    _isConfigured = true;
  }
}
