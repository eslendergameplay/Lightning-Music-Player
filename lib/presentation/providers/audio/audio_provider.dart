import 'dart:async';

import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/domain/repositories/audio_repository.dart';
import 'package:lightning_player/config/domain/repositories/playlist_repository.dart';
import 'package:lightning_player/infraestructure/datasources/audio_datasource_impl.dart';
import 'package:lightning_player/infraestructure/datasources/playlist_hive_datasource.dart';
import 'package:lightning_player/infraestructure/repositories/audio_repository_impl.dart';
import 'package:lightning_player/infraestructure/repositories/playlist_repository_impl.dart';
import 'package:lightning_player/infraestructure/services/key_value_storage_service.dart';
import 'package:lightning_player/infraestructure/services/key_value_storage_service_impl.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'audio_provider.g.dart';

/// Estado de audio con canciones, canción actual y mensajes.
class AudioState {
  final List<Music> songs;
  final Music? currentSong;
  final String? message;
  final bool isLoading;

  AudioState({
    this.songs = const [],
    this.currentSong,
    this.message,
    this.isLoading = false,
  });

  AudioState copyWith({
    List<Music>? songs,
    Music? currentSong,
    String? message,
    bool? isLoading,
  }) {
    return AudioState(
      songs: songs ?? this.songs,
      currentSong: currentSong ?? this.currentSong,
      message: message ?? this.message,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// Notificador de audio con operaciones CRUD y reproducción.
@Riverpod(keepAlive: true)
class AudioNotifier extends _$AudioNotifier {
  /// Tiempo máximo que puede tardar un escaneo antes de darse por fallido.
  static const Duration _scanTimeout = Duration(seconds: 25);

  List<String> _folders = const <String>[];
  final Set<String> _hidden = <String>{};

  /// Identifica la carga en curso para descartar resultados antiguos.
  int _loadToken = 0;

  @override
  AudioState build() {
    return AudioState();
  }

  /// Carga las canciones de las carpetas elegidas.
  ///
  /// Nunca deja el estado en "cargando": siempre termina apagando [isLoading].
  Future<void> loadSongs({List<String>? folders}) async {
    if (folders != null) _folders = folders;
    // "Ocultar" dura solo hasta la siguiente carga de la biblioteca.
    _hidden.clear();
    final token = ++_loadToken;
    state = state.copyWith(isLoading: true, message: '');

    try {
      final songs = await _loadFromRepo().timeout(_scanTimeout);
      if (token != _loadToken) return;
      state = state.copyWith(songs: songs, isLoading: false, message: '');
    } on TimeoutException {
      _setLoadError(
        token,
        'La biblioteca tardó demasiado en cargar. Pulsa Reintentar.',
      );
    } on CustomError catch (e) {
      _setLoadError(token, e.message);
    } catch (_) {
      _setLoadError(token, 'No se pudo cargar la biblioteca.');
    } finally {
      if (token == _loadToken && state.isLoading) {
        state = state.copyWith(isLoading: false);
      }
    }
  }

  /// Guarda el error solo si esta sigue siendo la carga más reciente.
  void _setLoadError(int token, String message) {
    if (token != _loadToken) return;
    state = state.copyWith(isLoading: false, message: message);
  }


  void setCurrentSong(Music? song) {
    state = state.copyWith(currentSong: song);
  }

  Future<void> onClearMessage() async {
    state = state.copyWith(message: '');
  }

  Future<void> addSong(Music song) async {
    state = state.copyWith(isLoading: true, message: '');
    try {
      final repo = ref.read(audioRepositoryProvider);
      await repo.addSong(song);
      final songs = state.songs;
      final updated = songs.any((s) => s.id == song.id)
          ? songs
          : (<Music>[...songs, song]..sort(_compareByTitle));
      state = state.copyWith(songs: updated, isLoading: false);
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: 'No se pudo agregar la canción.',
      );
    }
  }

  Future<void> editSongMetadata({
    required String id,
    String? title,
    String? artist,
  }) async {
    state = state.copyWith(isLoading: true, message: '');
    try {
      final repo = ref.read(audioRepositoryProvider);
      await repo.editMetadata(id: id, title: title, artist: artist);

      final newTitle = title?.trim();
      final newArtist = artist?.trim();
      state = state.copyWith(
        songs: state.songs.map((song) {
          if (song.id != id) return song;
          return song.copyWith(
            title: newTitle == null || newTitle.isEmpty ? null : newTitle,
            artist: newArtist == null || newArtist.isEmpty ? null : newArtist,
          );
        }).toList(),
        isLoading: false,
      );
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: 'No se pudieron guardar los metadatos.',
      );
    }
  }

  Future<List<Music>> getSongsByArtist(String artist) async {
    final songs = state.songs
        .where((s) => s.artist.toLowerCase() == artist.toLowerCase())
        .toList();
    if (songs.isNotEmpty) return songs;

    final repo = ref.read(audioRepositoryProvider);
    return await repo.getSongsByArtist(artist);
  }

  /// Oculta una canción de la lista sin borrar el archivo del dispositivo.
  ///
  /// Vuelve a aparecer al recargar la biblioteca (`loadSongs`).
  Future<void> deleteSong(String id) async {
    state = state.copyWith(isLoading: true, message: '');
    try {
      final repo = ref.read(audioRepositoryProvider);
      await repo.deleteSong(id);
      _hidden.add(id);
      state = state.copyWith(
        songs: state.songs.where((song) => song.id != id).toList(),
        isLoading: false,
      );
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: 'No se pudo ocultar la canción.',
      );
    }
  }

  Future<Music?> getSongDetail(String id) async {
    for (final song in state.songs) {
      if (song.id == id) return song;
    }
    final repo = ref.read(audioRepositoryProvider);
    return await repo.getSongById(id);
  }

  Future<List<Music>> _loadFromRepo() async {
    final repo = ref.read(audioRepositoryProvider);
    final songs = await repo.loadAllAudioFiles(folders: _folders);
    return songs.where((song) => !_hidden.contains(song.id)).toList();
  }

  static int _compareByTitle(Music a, Music b) =>
      a.title.toLowerCase().compareTo(b.title.toLowerCase());
}

/// Proveedor de repositorio de audio.
@Riverpod(keepAlive: true)
AudioRepository audioRepository(Ref ref) {
  return AudioRepositoryImpl(
    datasource: AudioDatasourceImpl(),
  );
}

/// Proveedor de repositorio de playlists persistidas con Hive.
@Riverpod(keepAlive: true)
PlaylistRepository playlistRepository(Ref ref) {
  return PlaylistRepositoryImpl(
    datasource: PlaylistHiveDatasource(),
  );
}

/// Proveedor de servicio de almacenamiento de clave-valor.
@Riverpod(keepAlive: true)
KeyValueStorageService keyValueStorageRepository(Ref ref) {
  return KeyValueStorageServiceImpl();
}
