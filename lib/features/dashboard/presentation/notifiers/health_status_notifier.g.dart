// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_status_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HealthStatusNotifier)
const healthStatusProvider = HealthStatusNotifierProvider._();

final class HealthStatusNotifierProvider
    extends $NotifierProvider<HealthStatusNotifier, HealthStatusState> {
  const HealthStatusNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthStatusNotifierHash();

  @$internal
  @override
  HealthStatusNotifier create() => HealthStatusNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthStatusState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthStatusState>(value),
    );
  }
}

String _$healthStatusNotifierHash() =>
    r'8000d253c310acce242c58eaf85d6c9dd5927811';

abstract class _$HealthStatusNotifier extends $Notifier<HealthStatusState> {
  HealthStatusState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<HealthStatusState, HealthStatusState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HealthStatusState, HealthStatusState>,
              HealthStatusState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
