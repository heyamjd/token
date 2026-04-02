import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../environment/domain/entities/environment_snapshot.dart';
import '../../../health_sync/domain/entities/daily_health_data.dart';
import '../../../../shared/providers/app_providers.dart';
import 'health_status_state.dart';

part 'health_status_notifier.g.dart';

@riverpod
class HealthStatusNotifier extends _$HealthStatusNotifier {
  @override
  HealthStatusState build() {
    const isTest = bool.fromEnvironment('FLUTTER_TEST');
    if (!isTest) {
      Future.microtask(refresh);
    }
    return const HealthStatusState();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final permissionResult =
          await ref
              .read(permissionManagerProvider)
              .requestAllRequiredPermissions();

      if (!permissionResult.runtimePermissionsGranted) {
        state = state.copyWith(
          isLoading: false,
          errorMessage:
              'Runtime permissions are required for activity, location, and notifications.',
        );
        return;
      }

      final healthRepository = ref.read(healthRepositoryProvider);
      final environmentRepository = ref.read(environmentRepositoryProvider);

      await healthRepository.requestPermissions();
      await healthRepository.syncDay(day: DateTime.now());

      final currentEnvironment =
          await environmentRepository.fetchCurrentEnvironment();

      final healthHistory = await healthRepository.getRecentHealthData(days: 7);
      final environmentHistory = await environmentRepository
          .getRecentEnvironment(days: 7);

      final todayHealth =
          healthHistory.isNotEmpty
              ? healthHistory.first
              : await healthRepository.fetchDailyHealthData(
                day: DateTime.now(),
              );

      final alert = ref
          .read(bioSyncAlertEngineProvider)
          .evaluate(environment: currentEnvironment, healthData: todayHealth);

      state = state.copyWith(
        isLoading: false,
        safetyScore: _computeSafetyScore(currentEnvironment, todayHealth),
        correlationMessage: _buildSleepEnvironmentCorrelation(
          healthHistory,
          environmentHistory,
        ),
        healthHistory: healthHistory,
        environmentHistory: environmentHistory,
        currentEnvironment: currentEnvironment,
        currentAlert: alert,
      );
    } catch (error) {
      state = state.copyWith(isLoading: false, errorMessage: error.toString());
    }
  }

  int _computeSafetyScore(
    EnvironmentSnapshot environment,
    DailyHealthData healthData,
  ) {
    var score = environment.safetyScore.toDouble();

    if (healthData.restingHeartRate > 0) {
      final strain = max(
        0.0,
        healthData.averageHeartRate - healthData.restingHeartRate,
      );
      score -= min(25.0, strain * 1.2);
    }

    return score.round().clamp(0, 100);
  }

  String _buildSleepEnvironmentCorrelation(
    List<DailyHealthData> healthHistory,
    List<EnvironmentSnapshot> environmentHistory,
  ) {
    if (healthHistory.length < 3 || environmentHistory.isEmpty) {
      return 'Need at least 3 days of paired sleep and humidity data for a meaningful trend.';
    }

    final humidityByDay = <String, double>{};
    for (final reading in environmentHistory) {
      humidityByDay[_dayKey(reading.observedAt)] = reading.humidity;
    }

    final paired = <({double sleepHours, double humidity})>[];
    for (final day in healthHistory) {
      final humidity = humidityByDay[_dayKey(day.day)];
      if (humidity != null) {
        paired.add((sleepHours: day.sleepHours, humidity: humidity));
      }
    }

    if (paired.isEmpty) {
      return 'No overlapping humidity and sleep samples were found yet.';
    }

    paired.sort((a, b) => b.sleepHours.compareTo(a.sleepHours));
    final best = paired.first;

    return 'You slept better when local humidity was ${best.humidity.toStringAsFixed(0)}%.';
  }

  String _dayKey(DateTime date) {
    return '${date.year}-${date.month}-${date.day}';
  }
}
