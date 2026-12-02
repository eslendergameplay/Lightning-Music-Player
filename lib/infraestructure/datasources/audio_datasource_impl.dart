import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:lightning_player/config/domain/datasources/audio_datasource.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/helpers/app_l10n.dart';
import 'package:lightning_player/config/helpers/error_handler.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';
import 'package:lightning_player/infraestructure/mappers/audio_mapper.dart';
import 'package:lightning_player/infraestructure/services/artwork_service.dart';
import 'package:lightning_player/infraestructure/services/audio_metadata_service.dart';
import 'package:lightning_player/infraestructure/services/audio_query_service.dart';
import 'package:lightning_player/infraestructure/services/permission_service.dart';
import 'package:on_audio_query/on_audio_query.dart';

class AudioDatasourceImpl implements AudioDatasource {
  AudioDatasourceImpl();

  final AudioQueryService _audioQuery = AudioQueryService();
  final AudioMetadataService _metadata = AudioMetadataService();
  final ArtworkService _artwork = ArtworkService();
  final PermissionService _permission = PermissionService();

  @override
  Future<List<Music>> loadAllAudioFiles({List<String> folders = const []}) async {
    try {
      if (kDebugMode) debugPrint('AudioDatasource.loadAllAudioFiles: inicio');

      // Paso 1: Consultar canciones de MediaStore
      if (kDebugMode) debugPrint('AudioDatasource: llamando a _querySongs');
      final songs = await _querySongs();
      if (kDebugMode) debugPrint('AudioDatasource: _querySongs devolvió ${songs.length} canciones');

      // Paso 2: Filtrar por carpetas si es necesario
      final filtered = folders.isEmpty
          ? songs
          : songs.where((song) => _isInside(song.data, folders)).toList();
      if (kDebugMode) debugPrint('AudioDatasource: ${filtered.length} canciones tras filtro');

      // Paso 3: Resolver artwork para cada canción
      if (kDebugMode) debugPrint('AudioDatasource: iniciando resolución de artwork');
      final payload = <Map<String, Object?>>[];
      for (int i = 0; i < filtered.length; i++) {
        final song = filtered[i];
        String resolvedArtwork = '';
        try {
          resolvedArtwork = await _artwork.getArtworkForSong(
            filePath: song.data,
            album: song.album ?? '',
            artist: song.artist ?? '',
          );
          if (kDebugMode && resolvedArtwork.isNotEmpty) {
            debugPrint(
              'AudioDatasource: artwork resuelto para ${song.data} '
              '(len=${resolvedArtwork.length})',
            );
          }
        } catch (e, stack) {
          if (kDebugMode) {
            debugPrint(
              'AudioDatasource: getArtworkForSong falló para ${song.data}: $e',
            );
            debugPrint('AudioDatasource: stack: $stack');
          }
          // Continuar sin artwork para esta canción.
        }
        payload.add(
          <String, Object?>{
            'id': song.id.toString(),
            'title': song.title,
            'artist': song.artist,
            'album': song.album,
            'path': song.data,
            'duration': song.duration,
            'artwork': resolvedArtwork,
          },
        );
        if (kDebugMode && (i + 1) % 10 == 0) {
          debugPrint('AudioDatasource: procesadas ${i + 1}/${filtered.length} canciones');
        }
      }
      if (kDebugMode) debugPrint('AudioDatasource: artwork resuelto para todas las canciones');

      // Paso 4: Leer metadatos en el isolate
      if (kDebugMode) debugPrint('AudioDatasource: llamando a AudioMapper.fileToMusicList');
      final result = await AudioMapper.fileToMusicList(payload: payload);
      if (kDebugMode) debugPrint('AudioDatasource: AudioMapper devolvió ${result.length} canciones');

      return result;
    } on CustomError {
      rethrow;
    } catch (e, stack) {
      if (kDebugMode) {
        debugPrint('AudioDatasource.loadAllAudioFiles: ERROR: $e');
        debugPrint('AudioDatasource.loadAllAudioFiles: stack: $stack');
      }
      throw CustomError(appL10n.errorAudioOperation, 500);
    }
  }

  @override
  Future<List<AudioFolder>> loadAudioFolders() async {
    try {
      final songs = await _querySongs();
      final counts = <String, int>{};
      for (final song in songs) {
        final folder = File(song.data).parent.path;
        counts[folder] = (counts[folder] ?? 0) + 1;
      }

      final folders = counts.entries
          .map(
            (entry) => AudioFolder(
              path: entry.key,
              name: _folderName(entry.key),
              songCount: entry.value,
            ),
          )
          .toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

      return folders;
    } on CustomError {
      rethrow;
    } catch (_) {
      throw CustomError(appL10n.errorAudioOperation, 500);
    }
  }

  @override
  Future<void> addSong(Music song) async {
    if (song.filePath.trim().isEmpty) {
      throw handleError(ErrorCase.notFound);
    }

    try {
      await _metadata.updateSongMetadata(
        id: song.id,
        filePath: song.filePath,
        title: song.title,
        artist: song.artist,
      );
    } on CustomError {
      rethrow;
    } catch (_) {
      throw CustomError(appL10n.errorUpdateSong, 500);
    }
  }

  @override
  Future<void> editMetadata({
    required String id,
    String? title,
    String? artist,
  }) async {
    try {
      if (title == null && artist == null) {
        throw handleError(ErrorCase.emptyField);
      }

      final song = await _findSongModelById(id);
      if (song == null) {
        throw handleError(ErrorCase.notFound);
      }

      await _metadata.updateSongMetadata(
        id: id,
        filePath: song.data,
        title: title,
        artist: artist,
      );
    } on CustomError {
      rethrow;
    } catch (_) {
      throw CustomError(appL10n.errorSaveMetadata, 500);
    }
  }

  @override
  Future<List<Music>> getSongsByArtist(String artist) async {
    try {
      final allSongs = await loadAllAudioFiles();
      return allSongs
          .where((s) => s.artist.toLowerCase() == artist.toLowerCase())
          .toList();
    } on CustomError {
      rethrow;
    } catch (_) {
      throw CustomError(appL10n.errorAudioOperation, 500);
    }
  }

  @override
  Future<void> deleteSong(String id) async {
    try {
      final song = await _findSongModelById(id);
      if (song == null) {
        throw handleError(ErrorCase.notFound);
      }
    } on CustomError {
      rethrow;
    } catch (_) {
      throw CustomError(appL10n.errorDeleteSong, 500);
    }
  }

  @override
  Future<Music?> getSongById(String id) async {
    try {
      final song = await _findSongModelById(id);
      if (song == null) return null;

      final artwork = await _artwork.getArtworkForSong(
        filePath: song.data,
        album: song.album ?? '',
        artist: song.artist ?? '',
      );

      return Music(
        id: song.id.toString(),
        title: song.title,
        artist: song.artist ?? '',
        album: song.album ?? '',
        artwork: artwork,
        genre: '',
        year: null,
        trackNumber: '',
        comment: null,
        composer: null,
        filePath: song.data,
        duration: song.duration != null
            ? Duration(milliseconds: song.duration!)
            : null,
      );
    } on CustomError {
      rethrow;
    } catch (_) {
      throw CustomError(appL10n.errorAudioOperation, 500);
    }
  }

  /// Consulta las canciones del dispositivo pidiendo el permiso de audio.
  Future<List<SongModel>> _querySongs() async {
    try {
      if (kDebugMode) debugPrint('AudioDatasource._querySongs: inicio');
      final granted = await _permission.ensureAudioPermission();
      if (kDebugMode) debugPrint('AudioDatasource._querySongs: permiso=$granted');
      if (!granted) {
        throw handleError(ErrorCase.permissionDenied);
      }

      if (kDebugMode) debugPrint('AudioDatasource._querySongs: llamando a audioQuery.querySongs');
      final result = await _audioQuery.querySongs(
        sortType: SongSortType.TITLE,
        orderType: OrderType.ASC_OR_SMALLER,
        uriType: UriType.EXTERNAL,
        ignoreCase: true,
      );
      if (kDebugMode) debugPrint('AudioDatasource._querySongs: audioQuery devolvió ${result.length} canciones');
      return result;
    } on CustomError {
      rethrow;
    } catch (e, stack) {
      if (kDebugMode) {
        debugPrint('AudioDatasource._querySongs: ERROR: $e');
        debugPrint('AudioDatasource._querySongs: stack: $stack');
      }
      rethrow;
    }
  }

  /// Busca una [SongModel] por su id sin volver a escanear toda la biblioteca.
  ///
  /// Vuelve a consultar MediaStore (rápido) en lugar de leer todos los
  /// metadatos de la biblioteca.
  Future<SongModel?> _findSongModelById(String id) async {
    try {
      final allSongs = await _querySongs();
      try {
        return allSongs.firstWhere((s) => s.id.toString() == id);
      } on StateError {
        return null;
      }
    } on CustomError {
      rethrow;
    }
  }

  bool _isInside(String filePath, List<String> folders) {
    for (final folder in folders) {
      if (filePath == folder || filePath.startsWith('$folder/')) {
        return true;
      }
    }
    return false;
  }

  String _folderName(String path) {
    final segments = path.split('/').where((s) => s.isNotEmpty).toList();
    return segments.isEmpty ? path : segments.last;
  }
}
