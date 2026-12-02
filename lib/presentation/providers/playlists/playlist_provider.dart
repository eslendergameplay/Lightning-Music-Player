import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'playlist_provider.g.dart';

/// Listas de reproducción persistidas localmente con Hive.
@Riverpod(keepAlive: true)
class PlaylistNotifier extends _$PlaylistNotifier {
  final Uuid _uuid = const Uuid();
  bool _loadScheduled = false;

  @override
  List<Playlist> build() {
    // Carga persistida en segundo plano al usar el provider por primera vez.
    if (!_loadScheduled) {
      _loadScheduled = true;
      Future<void>.microtask(load);
    }
    return <Playlist>[];
  }

  /// Carga las playlists guardadas. Nunca lanza al exterior.
  Future<void> load() async {
    try {
      final loaded = await ref.read(playlistRepositoryProvider).getPlaylists();
      // Si el usuario creó algo mientras cargaba, se conserva primero.
      final ids = state.map((p) => p.id).toSet();
      state = <Playlist>[
        ...state,
        ...loaded.where((playlist) => !ids.contains(playlist.id)),
      ];
    } on CustomError {
      if (kDebugMode) debugPrint('Error cargando playlists.');
    } catch (e) {
      if (kDebugMode) debugPrint('Error inesperado cargando playlists.');
    }
  }

  /// Crea una lista nueva y la devuelve.
  Playlist create(String name) {
    final normalized = name.trim();
    for (final playlist in state) {
      if (playlist.name.toLowerCase() == normalized.toLowerCase()) {
        return playlist;
      }
    }

    final playlist = Playlist(id: _uuid.v4(), name: normalized);
    state = <Playlist>[...state, playlist];
    _persist(playlist);
    return playlist;
  }

  /// Cambia el nombre de una lista.
  void rename(String id, String name) {
    final normalized = name.trim();
    if (normalized.isEmpty) return;
    if (state.any(
      (p) => p.id != id && p.name.toLowerCase() == normalized.toLowerCase(),
    )) {
      return;
    }

    Playlist? updated;
    state = state.map((playlist) {
      if (playlist.id != id) return playlist;
      updated = playlist.copyWith(name: normalized);
      return updated!;
    }).toList();

    if (updated != null) _persist(updated!);
  }

  /// Elimina una lista completa.
  void remove(String id) {
    state = state.where((p) => p.id != id).toList();
    _removePersisted(id);
  }

  /// Añade una canción a una lista evitando duplicados.
  void addSong(String id, Music song) {
    Playlist? updated;
    state = state.map((playlist) {
      if (playlist.id != id) return playlist;
      if (playlist.songs.any((s) => s.id == song.id)) return playlist;
      updated = playlist.copyWith(songs: <Music>[...playlist.songs, song]);
      return updated!;
    }).toList();

    if (updated != null) _persist(updated!);
  }

  /// Quita una canción de una lista.
  void removeSong(String id, String songId) {
    Playlist? updated;
    state = state.map((playlist) {
      if (playlist.id != id) return playlist;
      updated = playlist.copyWith(
        songs: playlist.songs.where((s) => s.id != songId).toList(),
      );
      return updated!;
    }).toList();

    if (updated != null) _persist(updated!);
  }

  /// Busca una lista por su id.
  Playlist? byId(String id) {
    for (final playlist in state) {
      if (playlist.id == id) return playlist;
    }
    return null;
  }

  /// Guarda en Hive sin interrumpir la UI si falla.
  Future<void> _persist(Playlist playlist) async {
    try {
      await ref.read(playlistRepositoryProvider).savePlaylist(playlist);
    } on CustomError {
      if (kDebugMode) debugPrint('Error guardando playlist.');
    } catch (e) {
      if (kDebugMode) debugPrint('Error inesperado guardando playlist.');
    }
  }

  /// Borra en Hive sin interrumpir la UI si falla.
  Future<void> _removePersisted(String id) async {
    try {
      await ref.read(playlistRepositoryProvider).deletePlaylist(id);
    } on CustomError {
      if (kDebugMode) debugPrint('Error eliminando playlist.');
    } catch (e) {
      if (kDebugMode) debugPrint('Error inesperado eliminando playlist.');
    }
  }
}
