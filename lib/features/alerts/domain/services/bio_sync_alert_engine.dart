import '../../../environment/domain/entities/environment_snapshot.dart';
import '../../../health_sync/domain/entities/daily_health_data.dart';
import '../entities/bio_sync_alert.dart';

class BioSyncAlertEngine {
  BioSyncAlert? evaluate({
    required EnvironmentSnapshot environment,
    required DailyHealthData healthData,
  }) {
    final elevatedThreshold = healthData.restingHeartRate <= 0
        ? 92.0
        : healthData.restingHeartRate + 12;
    final isHeartRateElevated =
        healthData.averageHeartRate > 0 &&
        healthData.averageHeartRate >= elevatedThreshold;

    if (environment.aqi > 100 && isHeartRateElevated) {
      return BioSyncAlert(
        title: 'Bio-Sync Alert',
        message:
            'Air quality is poor (AQI ${environment.aqi}) while heart rate is elevated. Reduce outdoor exertion and hydrate.',
        severity: environment.aqi > 150
            ? BioSyncAlertSeverity.critical
            : BioSyncAlertSeverity.warning,
        createdAt: DateTime.now(),
      );
    }

    if (environment.aqi > 100) {
      return BioSyncAlert(
        title: 'Air Quality Advisory',
        message:
            'AQI is above 100 in your area. Consider shorter outdoor sessions today.',
        severity: BioSyncAlertSeverity.caution,
        createdAt: DateTime.now(),
      );
    }

    return null;
  }
}
