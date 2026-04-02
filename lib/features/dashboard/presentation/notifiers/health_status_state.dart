import '../../../alerts/domain/entities/bio_sync_alert.dart';
import '../../../environment/domain/entities/environment_snapshot.dart';
import '../../../health_sync/domain/entities/daily_health_data.dart';

class HealthStatusState {
  const HealthStatusState({
    this.isLoading = false,
    this.safetyScore = 0,
    this.correlationMessage =
        'Collecting enough data to understand your sleep and environment relationship.',
    this.healthHistory = const [],
    this.environmentHistory = const [],
    this.currentEnvironment,
    this.currentAlert,
    this.errorMessage,
  });

  final bool isLoading;
  final int safetyScore;
  final String correlationMessage;
  final List<DailyHealthData> healthHistory;
  final List<EnvironmentSnapshot> environmentHistory;
  final EnvironmentSnapshot? currentEnvironment;
  final BioSyncAlert? currentAlert;
  final String? errorMessage;

  HealthStatusState copyWith({
    bool? isLoading,
    int? safetyScore,
    String? correlationMessage,
    List<DailyHealthData>? healthHistory,
    List<EnvironmentSnapshot>? environmentHistory,
    EnvironmentSnapshot? currentEnvironment,
    BioSyncAlert? currentAlert,
    String? errorMessage,
    bool clearError = false,
    bool clearAlert = false,
  }) {
    return HealthStatusState(
      isLoading: isLoading ?? this.isLoading,
      safetyScore: safetyScore ?? this.safetyScore,
      correlationMessage: correlationMessage ?? this.correlationMessage,
      healthHistory: healthHistory ?? this.healthHistory,
      environmentHistory: environmentHistory ?? this.environmentHistory,
      currentEnvironment: currentEnvironment ?? this.currentEnvironment,
      currentAlert: clearAlert ? null : (currentAlert ?? this.currentAlert),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
