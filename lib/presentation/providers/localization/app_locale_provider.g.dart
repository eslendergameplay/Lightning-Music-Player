// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_locale_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Idioma elegido por el usuario.
///
/// Devuelve `null` cuando se debe seguir el idioma del sistema. El valor se
/// guarda en las preferencias para conservarlo entre sesiones.

@ProviderFor(AppLocaleNotifier)
final appLocaleProvider = AppLocaleNotifierProvider._();

/// Idioma elegido por el usuario.
///
/// Devuelve `null` cuando se debe seguir el idioma del sistema. El valor se
/// guarda en las preferencias para conservarlo entre sesiones.
final class AppLocaleNotifierProvider
    extends $AsyncNotifierProvider<AppLocaleNotifier, Locale?> {
  /// Idioma elegido por el usuario.
  ///
  /// Devuelve `null` cuando se debe seguir el idioma del sistema. El valor se
  /// guarda en las preferencias para conservarlo entre sesiones.
  AppLocaleNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLocaleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLocaleNotifierHash();

  @$internal
  @override
  AppLocaleNotifier create() => AppLocaleNotifier();
}

String _$appLocaleNotifierHash() => r'54ee4bab276f4b5d386848964af8671e3fb029a4';

/// Idioma elegido por el usuario.
///
/// Devuelve `null` cuando se debe seguir el idioma del sistema. El valor se
/// guarda en las preferencias para conservarlo entre sesiones.

abstract class _$AppLocaleNotifier extends $AsyncNotifier<Locale?> {
  FutureOr<Locale?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Locale?>, Locale?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Locale?>, Locale?>,
              AsyncValue<Locale?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
