import 'package:dio/dio.dart';
import 'package:health/health.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/app_database.dart';
import '../../core/network/dio_client.dart';
import '../../core/permissions/permission_manager.dart';
import '../../features/alerts/domain/services/bio_sync_alert_engine.dart';
import '../../features/environment/data/datasources/google_air_quality_service.dart';
import '../../features/environment/data/repositories/environment_repository_impl.dart';
import '../../features/environment/domain/repositories/environment_repository.dart';
import '../../features/environment/domain/usecases/get_environment_snapshot_usecase.dart';
import '../../features/health_sync/data/datasources/health_connect_data_source.dart';
import '../../features/health_sync/data/repositories/health_repository_impl.dart';
import '../../features/health_sync/domain/repositories/health_repository.dart';
import '../../features/health_sync/domain/usecases/fetch_daily_health_data_usecase.dart';
import '../../features/insights/data/services/insight_service.dart';
import '../../features/insights/data/services/openai_insight_service.dart';

part 'app_providers.g.dart';

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
}

@riverpod
Dio dioClient(Ref ref) {
  return buildDioClient();
}

@riverpod
PermissionManager permissionManager(Ref ref) {
  return PermissionManager();
}

@riverpod
HealthConnectDataSource healthConnectDataSource(Ref ref) {
  return HealthConnectDataSource(health: Health());
}

@riverpod
HealthRepository healthRepository(Ref ref) {
  return HealthRepositoryImpl(
    dataSource: ref.watch(healthConnectDataSourceProvider),
    database: ref.watch(appDatabaseProvider),
  );
}

@riverpod
FetchDailyHealthDataUseCase fetchDailyHealthDataUseCase(Ref ref) {
  return FetchDailyHealthDataUseCase(ref.watch(healthRepositoryProvider));
}

@riverpod
GoogleAirQualityService googleAirQualityService(Ref ref) {
  return GoogleAirQualityService(ref.watch(dioClientProvider));
}

@riverpod
EnvironmentRepository environmentRepository(Ref ref) {
  return EnvironmentRepositoryImpl(
    airQualityService: ref.watch(googleAirQualityServiceProvider),
    database: ref.watch(appDatabaseProvider),
  );
}

@riverpod
GetEnvironmentSnapshotUseCase getEnvironmentSnapshotUseCase(Ref ref) {
  return GetEnvironmentSnapshotUseCase(
    ref.watch(environmentRepositoryProvider),
  );
}

@riverpod
BioSyncAlertEngine bioSyncAlertEngine(Ref ref) {
  return BioSyncAlertEngine();
}

@riverpod
InsightService insightService(Ref ref) {
  return OpenAiInsightService(dio: ref.watch(dioClientProvider));
}
