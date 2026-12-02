import 'dart:io';

import 'package:lightning_player/config/domain/datasources/audio_datasource.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/helpers/error_handler.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';
import 'package:lightning_player/infraestructure/mappers/audio_mapper.dart';
import 'package:lightning_player/infraestructure/services/audio_metadata_service.dart';
import 'package:lightning_player/infraestructure/services/audio_query_service.dart';
import 'package:lightning_player/infraestructure/services/permission_service.dart';
import 'package:on_audio_query/on_audio_query.dart';

class AudioDatasourceImpl implements AudioDatasource {
  AudioDatasourceImpl();

  final AudioQueryService _audioQuery = AudioQueryService();
  final AudioMetadataService _metadata = AudioMetadataService();
  final PermissionService _permission = PermissionService();

  @override
  Future<List<Music>> loadAllAudioFiles({List<String> folders = const []}) async {
    try {
      final songs = await _querySongs();
      final filtered = folders.isEmpty
          ? songs
          : songs.where((song) => _isInside(song.data, folders)).toList();

      return await AudioMapper.fileToMusicList(songs: filtered);
    } on CustomError {
      rethrow;
    } catch (_) {
      throw CustomError('No se pudo completar la operación con el audio.', 500);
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
      throw CustomError('No se pudo completar la operación con el audio.', 500);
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
      throw CustomError('No se pudo actualizar la canción.', 500);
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
      throw CustomError('No se pudieron guardar los metadatos.', 500);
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
      throw CustomError('No se pudo completar la operación con el audio.', 500);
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
      throw CustomError('No se pudo completar la operación con el audio.', 500);
    }
  }

  @override
  Future<Music?> getSongById(String id) async {
    try {
      final song = await _findSongModelById(id);
      if (song == null) return null;
      return Music(
        id: song.id.toString(),
        title: song.title,
        artist: song.artist ?? '',
        album: song.album ?? '',
        artwork: '',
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
      throw CustomError('No se pudo completar la operación con el audio.', 500);
    }
  }

  /// Consulta las canciones del dispositivo pidiendo el permiso de audio.
  Future<List<SongModel>> _querySongs() async {
    final granted = await _permission.ensureAudioPermission();
    if (!granted) {
      throw handleError(ErrorCase.permissionDenied);
    }

    return await _audioQuery.querySongs(
      sortType: SongSortType.TITLE,
      orderType: OrderType.ASC_OR_SMALLER,
      uriType: UriType.EXTERNAL,
      ignoreCase: true,
    );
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
