import 'dart:io';
import 'dart:isolate';

import 'package:audio_metadata_reader/audio_metadata_reader.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:on_audio_query/on_audio_query.dart';

/// Mapeador de objetos de audio a entidades de dominio.
class AudioMapper {
  AudioMapper._();

  /// Convierte las canciones de MediaStore en entidades leyendo sus metadatos.
  ///
  /// La lectura de archivos se hace en un isolate aparte para que no bloquee
  /// la interfaz mientras se recorre toda la biblioteca.
  static Future<List<Music>> fileToMusicList({
    required List<SongModel> songs,
  }) {
    final payload = <Map<String, Object?>>[
      for (final song in songs)
        <String, Object?>{
          'id': song.id.toString(),
          'title': song.title,
          'artist': song.artist,
          'album': song.album,
          'path': song.data,
          'duration': song.duration,
        },
    ];

    return Isolate.run(() => _readMetadataForSongs(payload));
  }
}

/// Lee los metadatos de cada archivo. Se ejecuta en su propio isolate.
///
/// Si un archivo no se puede leer se usa directamente lo que ya reportó
/// MediaStore, de forma que una canción corrupta no rompa la carga completa.
Future<List<Music>> _readMetadataForSongs(
  List<Map<String, Object?>> payload,
) async {
  final result = <Music>[];

  for (final item in payload) {
    final path = item['path'] as String? ?? '';
    if (path.isEmpty) continue;

    final file = File(path);
    if (!await file.exists()) continue;

    AudioMetadata? metadata;
    try {
      metadata = readMetadata(file);
    } catch (_) {
      metadata = null;
    }

    final fallbackTitle = (item['title'] as String? ?? '').trim();
    final fallbackArtist = (item['artist'] as String? ?? '').trim();
    final fallbackAlbum = (item['album'] as String? ?? '').trim();
    final fallbackDurationMs = item['duration'] as int? ?? 0;

    final artist = (metadata?.artist ?? fallbackArtist).trim();

    result.add(
      Music(
        id: item['id'] as String? ?? path,
        title: metadata?.title ?? (fallbackTitle.isEmpty ? path : fallbackTitle),
        artist: artist.isEmpty ? 'unknown' : artist,
        album: metadata?.album ?? fallbackAlbum,
        artwork: '',
        genre: metadata != null && metadata.genres.isNotEmpty
            ? metadata.genres.first
            : '',
        year: metadata?.year,
        trackNumber: metadata?.trackNumber?.toString() ?? '',
        comment: null,
        composer: null,
        filePath: path,
        duration:
            metadata?.duration ??
            (fallbackDurationMs > 0
                ? Duration(milliseconds: fallbackDurationMs)
                : null),
      ),
    );
  }

  return result;
}
