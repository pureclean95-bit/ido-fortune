// GENERATED CODE - DO NOT MODIFY BY HAND
// dart run build_runner build 로 자동 생성됩니다.

part of 'app_router.dart';

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member

/// Copied from Riverpod with modifications to original source file(s)
/// See https://riverpod.dev

String _$appRouterHash() => r'appRouter_placeholder_hash';

/// See also [appRouter].
@ProviderFor(appRouter)
final appRouterProvider = Provider<GoRouter>.internal(
  appRouter,
  name: r'appRouterProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appRouterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
typedef AppRouterRef = ProviderRef<GoRouter>;
