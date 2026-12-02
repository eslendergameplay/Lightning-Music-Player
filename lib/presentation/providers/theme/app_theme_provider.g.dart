// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_theme_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppThemeNotifier)
final appThemeProvider = AppThemeNotifierProvider._();

final class AppThemeNotifierProvider
    extends $AsyncNotifierProvider<AppThemeNotifier, AppThemePreference> {
  AppThemeNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appThemeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appThemeNotifierHash();

  @$internal
  @override
  AppThemeNotifier create() => AppThemeNotifier();
}

String _$appThemeNotifierHash() => r'4a3dc5a5f5ae6beb30805e726dd178f5060a8962';

abstract class _$AppThemeNotifier extends $AsyncNotifier<AppThemePreference> {
  FutureOr<AppThemePreference> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AppThemePreference>, AppThemePreference>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AppThemePreference>, AppThemePreference>,
              AsyncValue<AppThemePreference>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
