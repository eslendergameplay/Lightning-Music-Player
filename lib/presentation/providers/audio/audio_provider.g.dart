// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Notificador de audio con operaciones CRUD y reproducción.

@ProviderFor(AudioNotifier)
final audioProvider = AudioNotifierProvider._();

/// Notificador de audio con operaciones CRUD y reproducción.
final class AudioNotifierProvider
    extends $NotifierProvider<AudioNotifier, AudioState> {
  /// Notificador de audio con operaciones CRUD y reproducción.
  AudioNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioNotifierHash();

  @$internal
  @override
  AudioNotifier create() => AudioNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioState>(value),
    );
  }
}

String _$audioNotifierHash() => r'740a7262a2b387ee35985426cd34d2a90b9d9a67';

/// Notificador de audio con operaciones CRUD y reproducción.

abstract class _$AudioNotifier extends $Notifier<AudioState> {
  AudioState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AudioState, AudioState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AudioState, AudioState>,
              AudioState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Proveedor de repositorio de audio.

@ProviderFor(audioRepository)
final audioRepositoryProvider = AudioRepositoryProvider._();

/// Proveedor de repositorio de audio.

final class AudioRepositoryProvider
    extends
        $FunctionalProvider<AudioRepository, AudioRepository, AudioRepository>
    with $Provider<AudioRepository> {
  /// Proveedor de repositorio de audio.
  AudioRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioRepositoryHash();

  @$internal
  @override
  $ProviderElement<AudioRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AudioRepository create(Ref ref) {
    return audioRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioRepository>(value),
    );
  }
}

String _$audioRepositoryHash() => r'fe12288af83d4a6464c03506efa3b6b81a89ea2c';

/// Proveedor de repositorio de playlists persistidas con Hive.

@ProviderFor(playlistRepository)
final playlistRepositoryProvider = PlaylistRepositoryProvider._();

/// Proveedor de repositorio de playlists persistidas con Hive.

final class PlaylistRepositoryProvider
    extends
        $FunctionalProvider<
          PlaylistRepository,
          PlaylistRepository,
          PlaylistRepository
        >
    with $Provider<PlaylistRepository> {
  /// Proveedor de repositorio de playlists persistidas con Hive.
  PlaylistRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playlistRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playlistRepositoryHash();

  @$internal
  @override
  $ProviderElement<PlaylistRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PlaylistRepository create(Ref ref) {
    return playlistRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlaylistRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlaylistRepository>(value),
    );
  }
}

String _$playlistRepositoryHash() =>
    r'49dafb2a9925b719108ce7a3aff1b555fbddefe1';

/// Proveedor de servicio de almacenamiento de clave-valor.

@ProviderFor(keyValueStorageRepository)
final keyValueStorageRepositoryProvider = KeyValueStorageRepositoryProvider._();

/// Proveedor de servicio de almacenamiento de clave-valor.

final class KeyValueStorageRepositoryProvider
    extends
        $FunctionalProvider<
          KeyValueStorageService,
          KeyValueStorageService,
          KeyValueStorageService
        >
    with $Provider<KeyValueStorageService> {
  /// Proveedor de servicio de almacenamiento de clave-valor.
  KeyValueStorageRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keyValueStorageRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keyValueStorageRepositoryHash();

  @$internal
  @override
  $ProviderElement<KeyValueStorageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  KeyValueStorageService create(Ref ref) {
    return keyValueStorageRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KeyValueStorageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KeyValueStorageService>(value),
    );
  }
}

String _$keyValueStorageRepositoryHash() =>
    r'5e48f1998562654905ec06a2a1d1883910f422df';
