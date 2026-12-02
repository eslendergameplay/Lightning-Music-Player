// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folders_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Carpetas de audio detectadas en el dispositivo.

@ProviderFor(AudioFolders)
final audioFoldersProvider = AudioFoldersProvider._();

/// Carpetas de audio detectadas en el dispositivo.
final class AudioFoldersProvider
    extends $AsyncNotifierProvider<AudioFolders, List<AudioFolder>> {
  /// Carpetas de audio detectadas en el dispositivo.
  AudioFoldersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioFoldersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioFoldersHash();

  @$internal
  @override
  AudioFolders create() => AudioFolders();
}

String _$audioFoldersHash() => r'9bb3516ce527a240ef7b6423472cfbb6ff97a17e';

/// Carpetas de audio detectadas en el dispositivo.

abstract class _$AudioFolders extends $AsyncNotifier<List<AudioFolder>> {
  FutureOr<List<AudioFolder>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<AudioFolder>>, List<AudioFolder>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<AudioFolder>>, List<AudioFolder>>,
              AsyncValue<List<AudioFolder>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Carpetas elegidas por el usuario para la biblioteca.
///
/// Una lista vacía significa que se usan todas las carpetas del dispositivo.

@ProviderFor(SelectedFolders)
final selectedFoldersProvider = SelectedFoldersProvider._();

/// Carpetas elegidas por el usuario para la biblioteca.
///
/// Una lista vacía significa que se usan todas las carpetas del dispositivo.
final class SelectedFoldersProvider
    extends $AsyncNotifierProvider<SelectedFolders, List<String>> {
  /// Carpetas elegidas por el usuario para la biblioteca.
  ///
  /// Una lista vacía significa que se usan todas las carpetas del dispositivo.
  SelectedFoldersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedFoldersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedFoldersHash();

  @$internal
  @override
  SelectedFolders create() => SelectedFolders();
}

String _$selectedFoldersHash() => r'5a88aa9d120b92ea529d806af1b07cd3653037da';

/// Carpetas elegidas por el usuario para la biblioteca.
///
/// Una lista vacía significa que se usan todas las carpetas del dispositivo.

abstract class _$SelectedFolders extends $AsyncNotifier<List<String>> {
  FutureOr<List<String>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<String>>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<String>>, List<String>>,
              AsyncValue<List<String>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
