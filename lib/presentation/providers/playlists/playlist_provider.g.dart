// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Listas de reproducción persistidas localmente con Hive.

@ProviderFor(PlaylistNotifier)
final playlistProvider = PlaylistNotifierProvider._();

/// Listas de reproducción persistidas localmente con Hive.
final class PlaylistNotifierProvider
    extends $NotifierProvider<PlaylistNotifier, List<Playlist>> {
  /// Listas de reproducción persistidas localmente con Hive.
  PlaylistNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playlistProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playlistNotifierHash();

  @$internal
  @override
  PlaylistNotifier create() => PlaylistNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Playlist> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Playlist>>(value),
    );
  }
}

String _$playlistNotifierHash() => r'36b4425c22f5734fe5e20d2500fb9cfdd8a58c7b';

/// Listas de reproducción persistidas localmente con Hive.

abstract class _$PlaylistNotifier extends $Notifier<List<Playlist>> {
  List<Playlist> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<Playlist>, List<Playlist>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Playlist>, List<Playlist>>,
              List<Playlist>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
