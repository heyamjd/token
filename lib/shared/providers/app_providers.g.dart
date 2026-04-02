// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appDatabase)
const appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  const AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'44154e51c3f3079ee293d8ad0ebd1e17cca871ed';

@ProviderFor(dioClient)
const dioClientProvider = DioClientProvider._();

final class DioClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  const DioClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioClientHash() => r'04ab7d1b8b4a9f2cd1e328a8273bb538da343b61';

@ProviderFor(permissionManager)
const permissionManagerProvider = PermissionManagerProvider._();

final class PermissionManagerProvider
    extends
        $FunctionalProvider<
          PermissionManager,
          PermissionManager,
          PermissionManager
        >
    with $Provider<PermissionManager> {
  const PermissionManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'permissionManagerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$permissionManagerHash();

  @$internal
  @override
  $ProviderElement<PermissionManager> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PermissionManager create(Ref ref) {
    return permissionManager(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PermissionManager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PermissionManager>(value),
    );
  }
}

String _$permissionManagerHash() => r'aaf8af85e46f3065543d3802086a7e3af4eb5184';

@ProviderFor(healthConnectDataSource)
const healthConnectDataSourceProvider = HealthConnectDataSourceProvider._();

final class HealthConnectDataSourceProvider
    extends
        $FunctionalProvider<
          HealthConnectDataSource,
          HealthConnectDataSource,
          HealthConnectDataSource
        >
    with $Provider<HealthConnectDataSource> {
  const HealthConnectDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthConnectDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthConnectDataSourceHash();

  @$internal
  @override
  $ProviderElement<HealthConnectDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HealthConnectDataSource create(Ref ref) {
    return healthConnectDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthConnectDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthConnectDataSource>(value),
    );
  }
}

String _$healthConnectDataSourceHash() =>
    r'3b4ab9abbcafba066bf0bb54fa84ec35597735e9';

@ProviderFor(healthRepository)
const healthRepositoryProvider = HealthRepositoryProvider._();

final class HealthRepositoryProvider
    extends
        $FunctionalProvider<
          HealthRepository,
          HealthRepository,
          HealthRepository
        >
    with $Provider<HealthRepository> {
  const HealthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthRepositoryHash();

  @$internal
  @override
  $ProviderElement<HealthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HealthRepository create(Ref ref) {
    return healthRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthRepository>(value),
    );
  }
}

String _$healthRepositoryHash() => r'1465690a108bcb3c2a0a77cac79e61710a7bd649';

@ProviderFor(fetchDailyHealthDataUseCase)
const fetchDailyHealthDataUseCaseProvider =
    FetchDailyHealthDataUseCaseProvider._();

final class FetchDailyHealthDataUseCaseProvider
    extends
        $FunctionalProvider<
          FetchDailyHealthDataUseCase,
          FetchDailyHealthDataUseCase,
          FetchDailyHealthDataUseCase
        >
    with $Provider<FetchDailyHealthDataUseCase> {
  const FetchDailyHealthDataUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchDailyHealthDataUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchDailyHealthDataUseCaseHash();

  @$internal
  @override
  $ProviderElement<FetchDailyHealthDataUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FetchDailyHealthDataUseCase create(Ref ref) {
    return fetchDailyHealthDataUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FetchDailyHealthDataUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FetchDailyHealthDataUseCase>(value),
    );
  }
}

String _$fetchDailyHealthDataUseCaseHash() =>
    r'94ecf3664e94957950c21644b591a472d0a96795';

@ProviderFor(googleAirQualityService)
const googleAirQualityServiceProvider = GoogleAirQualityServiceProvider._();

final class GoogleAirQualityServiceProvider
    extends
        $FunctionalProvider<
          GoogleAirQualityService,
          GoogleAirQualityService,
          GoogleAirQualityService
        >
    with $Provider<GoogleAirQualityService> {
  const GoogleAirQualityServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'googleAirQualityServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$googleAirQualityServiceHash();

  @$internal
  @override
  $ProviderElement<GoogleAirQualityService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GoogleAirQualityService create(Ref ref) {
    return googleAirQualityService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoogleAirQualityService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoogleAirQualityService>(value),
    );
  }
}

String _$googleAirQualityServiceHash() =>
    r'a2190da8a4685bab55670fd934532b6aab47a45d';

@ProviderFor(environmentRepository)
const environmentRepositoryProvider = EnvironmentRepositoryProvider._();

final class EnvironmentRepositoryProvider
    extends
        $FunctionalProvider<
          EnvironmentRepository,
          EnvironmentRepository,
          EnvironmentRepository
        >
    with $Provider<EnvironmentRepository> {
  const EnvironmentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'environmentRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$environmentRepositoryHash();

  @$internal
  @override
  $ProviderElement<EnvironmentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EnvironmentRepository create(Ref ref) {
    return environmentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EnvironmentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EnvironmentRepository>(value),
    );
  }
}

String _$environmentRepositoryHash() =>
    r'05f3b807e92bf14bd263d481f38d365b3f59ae43';

@ProviderFor(getEnvironmentSnapshotUseCase)
const getEnvironmentSnapshotUseCaseProvider =
    GetEnvironmentSnapshotUseCaseProvider._();

final class GetEnvironmentSnapshotUseCaseProvider
    extends
        $FunctionalProvider<
          GetEnvironmentSnapshotUseCase,
          GetEnvironmentSnapshotUseCase,
          GetEnvironmentSnapshotUseCase
        >
    with $Provider<GetEnvironmentSnapshotUseCase> {
  const GetEnvironmentSnapshotUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getEnvironmentSnapshotUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getEnvironmentSnapshotUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetEnvironmentSnapshotUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetEnvironmentSnapshotUseCase create(Ref ref) {
    return getEnvironmentSnapshotUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetEnvironmentSnapshotUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetEnvironmentSnapshotUseCase>(
        value,
      ),
    );
  }
}

String _$getEnvironmentSnapshotUseCaseHash() =>
    r'6ed979346fd1c3aee7a439d4648696237fa64c21';

@ProviderFor(bioSyncAlertEngine)
const bioSyncAlertEngineProvider = BioSyncAlertEngineProvider._();

final class BioSyncAlertEngineProvider
    extends
        $FunctionalProvider<
          BioSyncAlertEngine,
          BioSyncAlertEngine,
          BioSyncAlertEngine
        >
    with $Provider<BioSyncAlertEngine> {
  const BioSyncAlertEngineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bioSyncAlertEngineProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bioSyncAlertEngineHash();

  @$internal
  @override
  $ProviderElement<BioSyncAlertEngine> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BioSyncAlertEngine create(Ref ref) {
    return bioSyncAlertEngine(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BioSyncAlertEngine value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BioSyncAlertEngine>(value),
    );
  }
}

String _$bioSyncAlertEngineHash() =>
    r'b9f3c21bc46318a0f8cfc6bc34ca3f238f9d1bc6';

@ProviderFor(insightService)
const insightServiceProvider = InsightServiceProvider._();

final class InsightServiceProvider
    extends $FunctionalProvider<InsightService, InsightService, InsightService>
    with $Provider<InsightService> {
  const InsightServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'insightServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$insightServiceHash();

  @$internal
  @override
  $ProviderElement<InsightService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  InsightService create(Ref ref) {
    return insightService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InsightService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InsightService>(value),
    );
  }
}

String _$insightServiceHash() => r'a125d900f078309a8accee6b95dbed18b759e1d9';
