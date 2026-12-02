import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:audio_metadata_reader/audio_metadata_reader.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';

/// Mapeador de objetos de audio a entidades de dominio.
///
/// La lectura de archivos se hace en un isolate aparte para que no bloquee
/// la interfaz mientras se recorre toda la biblioteca.
class AudioMapper {
  AudioMapper._();

  /// Convierte las canciones de MediaStore en entidades leyendo sus metadatos.
  ///
  /// [payload] debe contener mapas con las claves: id, title, artist, album,
  /// path, duration, artwork (opcional, ya resuelto por el datasource).
  static Future<List<Music>> fileToMusicList({
    required List<Map<String, Object?>> payload,
  }) {
    return Isolate.run(() => _readMetadataForSongs(payload));
  }
}

/// Extrae la lista de [Picture] de cualquier objeto de metadatos.
///
/// Cada formato de archivo (MP3, MP4, Vorbis, RIFF, APE) almacena las
/// imágenes en una propiedad distinta. Esta función unifica el acceso.
List<Picture> _extractPictures(dynamic metadata) {
  if (metadata == null) return const <Picture>[];

  // MP3, Vorbis, RIFF, APE: propiedad 'pictures' (lista)
  try {
    final picturesProp = metadata.pictures;
    if (picturesProp is List && picturesProp.isNotEmpty) {
      return picturesProp.whereType<Picture>().toList();
    }
  } catch (_) {}

  // MP4: propiedad 'picture' (única)
  try {
    final pictureProp = metadata.picture;
    if (pictureProp is Picture) return [pictureProp];
  } catch (_) {}

  return const <Picture>[];
}

/// Lee los metadatos de cada archivo. Se ejecuta en su propio isolate.
///
/// Si un archivo no se puede leer se usa directamente lo que ya reportó
/// MediaStore, de forma que una canción corrupta no rompa la carga completa.
Future<List<Music>> _readMetadataForSongs(
  List<Map<String, Object?>> payload,
) async {
  final result = <Music>[];

  if (kDebugMode) debugPrint('AudioMapper._readMetadataForSongs: inicio con ${payload.length} canciones');

  for (int i = 0; i < payload.length; i++) {
    final item = payload[i];
    final path = item['path'] as String? ?? '';
    if (path.isEmpty) continue;

    final file = File(path);
    if (!await file.exists()) continue;

    // TODO: envolver TODO el procesamiento de cada canción en try-catch
    // para que una canción corrupta no rompa toda la carga de la biblioteca.
    try {
      dynamic metadata;
      try {
        metadata = readAllMetadata(file, getImage: true);
        if (kDebugMode) {
          debugPrint(
            'AudioMapper._readMetadataForSongs: path=$path loaded=true',
          );
          try {
            debugPrint(
              'AudioMapper._readMetadataForSongs: pictures=${metadata.pictures.length}',
            );
          } catch (_) {
            debugPrint(
              'AudioMapper._readMetadataForSongs: pictures=n/a (single picture type)',
            );
          }
        }
      } catch (e) {
        metadata = null;
        if (kDebugMode) {
          debugPrint('AudioMapper._readMetadataForSongs: readAllMetadata falló para $path: $e');
        }
      }

      final fallbackTitle = (item['title'] as String? ?? '').trim();
      final fallbackArtist = (item['artist'] as String? ?? '').trim();
      final fallbackAlbum = (item['album'] as String? ?? '').trim();
      final fallbackDurationMs = item['duration'] as int? ?? 0;

      // Extraer propiedades de metadatos de forma defensiva (cada formato
      // usa nombres de propiedad distintos).
      String extArtist = fallbackArtist;
      String extTitle = fallbackTitle;
      String extAlbum = fallbackAlbum;
      DateTime? extYear;
      int? extTrackNumber;
      Duration? extDuration;
      List<String> extGenres = <String>[];

      if (metadata != null) {
        // Título
        try {
          final t = metadata.title;
          if (t is String && t.isNotEmpty) extTitle = t;
        } catch (_) {}
        try {
          final t = metadata.songName;
          if (t is String && t.isNotEmpty) extTitle = t;
        } catch (_) {}

        // Artista
        try {
          final a = metadata.artist;
          if (a is String && a.isNotEmpty) extArtist = a;
        } catch (_) {}
        try {
          final a = metadata.leadPerformer;
          if (a is String && a.isNotEmpty) extArtist = a;
        } catch (_) {}

        // Álbum
        try {
          final al = metadata.album;
          if (al is String && al.isNotEmpty) extAlbum = al;
        } catch (_) {}

        // Año
        try {
          final y = metadata.year;
          if (y is DateTime) extYear = y;
        } catch (_) {}
        try {
          final y = metadata.date;
          if (y is DateTime) extYear = y;
        } catch (_) {}

        // Número de pista
        try {
          final tn = metadata.trackNumber;
          if (tn is int) extTrackNumber = tn;
        } catch (_) {}

        // Duración
        try {
          final d = metadata.duration;
          if (d is Duration) extDuration = d;
        } catch (_) {}

        // Géneros
        try {
          final g = metadata.genres;
          if (g is List && g.isNotEmpty) {
            extGenres = g.whereType<String>().toList();
          }
        } catch (_) {}
        try {
          final g = metadata.genre;
          if (g is String && g.isNotEmpty) extGenres = [g];
        } catch (_) {}
        try {
          final g = metadata.contentType;
          if (g is String && g.isNotEmpty) extGenres = [g];
        } catch (_) {}
      }

      final artist = extArtist.isEmpty ? fallbackArtist : extArtist;

      // Usar artwork ya resuelto (de MediaStore o carpeta) si viene del payload;
      // si no, intentar leer artwork embebido del archivo.
      String artwork = (item['artwork'] as String? ?? '');
      if (artwork.isEmpty && metadata != null) {
        final pictures = _extractPictures(metadata);
        if (pictures.isNotEmpty) {
          final picture = pictures.firstWhere(
            (p) => p.pictureType == PictureType.coverFront,
            orElse: () => pictures.first,
          );
          final base64 = base64Encode(picture.bytes);
          artwork = 'data:${picture.mimetype};base64,$base64';
        }
      }

      result.add(
        Music(
          id: item['id'] as String? ?? path,
          title: extTitle.isNotEmpty ? extTitle : (fallbackTitle.isNotEmpty ? fallbackTitle : path),
          artist: artist.isEmpty ? 'unknown' : artist,
          album: extAlbum.isNotEmpty ? extAlbum : fallbackAlbum,
          artwork: artwork,
          genre: extGenres.isNotEmpty ? extGenres.first : '',
          year: extYear,
          trackNumber: extTrackNumber?.toString() ?? '',
          comment: null,
          composer: null,
          filePath: path,
          duration: extDuration ??
              (fallbackDurationMs > 0
                  ? Duration(milliseconds: fallbackDurationMs)
                  : null),
        ),
      );

      if (kDebugMode && (i + 1) % 10 == 0) {
        debugPrint('AudioMapper: procesadas ${i + 1}/${payload.length} canciones');
      }
    } catch (e, stack) {
      if (kDebugMode) {
        debugPrint('AudioMapper._readMetadataForSongs: ERROR procesando canción $path: $e');
        debugPrint('AudioMapper._readMetadataForSongs: stack: $stack');
      }
      // Continuar con la siguiente canción.
    }
  }

  if (kDebugMode) debugPrint('AudioMapper._readMetadataForSongs: terminó con ${result.length} canciones');

  return result;
}
