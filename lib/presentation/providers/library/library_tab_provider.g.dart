// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_tab_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Pestaña activa de la biblioteca.

@ProviderFor(LibraryTabNotifier)
final libraryTabProvider = LibraryTabNotifierProvider._();

/// Pestaña activa de la biblioteca.
final class LibraryTabNotifierProvider
    extends $NotifierProvider<LibraryTabNotifier, int> {
  /// Pestaña activa de la biblioteca.
  LibraryTabNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryTabProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryTabNotifierHash();

  @$internal
  @override
  LibraryTabNotifier create() => LibraryTabNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$libraryTabNotifierHash() =>
    r'8b91ac766a394a63343a615d846f0552c0b2d4ab';

/// Pestaña activa de la biblioteca.

abstract class _$LibraryTabNotifier extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
