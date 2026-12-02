import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:audio_metadata_reader/audio_metadata_reader.dart';
import 'package:lightning_player/infraestructure/services/audio_metadata_service.dart';

/// Servicio para obtener artwork de una canción probando múltiples fuentes:
/// 1. Imagen embebida en el archivo de audio (ID3, Vorbis, etc.)
/// 2. Imagen en la carpeta del álbum (folder.jpg, cover.jpg, albumart.*)
///
/// Se usa en cascada: si una fuente falla, se prueba la siguiente.
///
/// Nota: el artwork de MediaStore (content:// URI) requiere código nativo de
/// Android para abrirse, por lo que queda como mejora futura.
class ArtworkService {
  ArtworkService._();
  static final ArtworkService _instance = ArtworkService._();
  factory ArtworkService() => _instance;

  final AudioMetadataService _metadata = AudioMetadataService();

  /// Obtiene el artwork de una canción probando las fuentes en orden.
  ///
  /// Devuelve un data URI `data:<mimetype>;base64,...` o `''` si no se encuentra.
  Future<String> getArtworkForSong({
    required String filePath,
    required String album,
    required String artist,
  }) async {
    // 1. Intentar leer artwork embebido en el archivo.
    final embedded = await _readEmbeddedArtwork(filePath);
    if (embedded.isNotEmpty) {
      if (kDebugMode) {
        debugPrint('ArtworkService: artwork embebido para $filePath');
      }
      return embedded;
    }

    // 2. Intentar buscar imagen en la carpeta del álbum.
    final folderArt = await _readFolderArtwork(File(filePath).parent.path);
    if (folderArt.isNotEmpty) {
      if (kDebugMode) {
        debugPrint('ArtworkService: artwork de carpeta para $filePath');
      }
      return folderArt;
    }

    if (kDebugMode) {
      debugPrint('ArtworkService: sin artwork para $filePath (álbum: $album)');
    }
    return '';
  }

  /// Lee artwork embebido en el archivo de audio.
  Future<String> _readEmbeddedArtwork(String filePath) async {
    try {
      final metadata = _metadata.readMetadata(File(filePath));
      final pictures = _extractPictures(metadata);
      if (pictures.isNotEmpty) {
        final picture = pictures.firstWhere(
          (p) => p.pictureType == PictureType.coverFront,
          orElse: () => pictures.first,
        );
        final base64 = base64Encode(picture.bytes);
        return 'data:${picture.mimetype};base64,$base64';
      }
    } catch (_) {
      // Ignorar errores de lectura de metadatos.
    }
    return '';
  }

  /// Extrae la lista de [Picture] de cualquier objeto de metadatos.
  ///
  /// Cada formato (MP3, MP4, Vorbis, RIFF, APE) almacena las imágenes en una
  /// propiedad distinta. Esta función unifica el acceso.
  List<Picture> _extractPictures(dynamic metadata) {
    if (metadata == null) return const <Picture>[];

    // MP3: propiedad 'pictures'
    final picturesProp = metadata.pictures;
    if (picturesProp is List && picturesProp.isNotEmpty) {
      return picturesProp.whereType<Picture>().toList();
    }

    // MP4: propiedad 'picture' (única)
    final pictureProp = metadata.picture;
    if (pictureProp is Picture) return [pictureProp];

    return const <Picture>[];
  }

  /// Busca una imagen de portada en la carpeta del álbum.
  ///
  /// Nombres buscados: folder.jpg, cover.jpg, albumart.jpg, front.jpg,
  /// y sus variantes en PNG.
  Future<String> _readFolderArtwork(String folderPath) async {
    final candidates = <String>[
      'folder.jpg',
      'folder.jpeg',
      'folder.png',
      'cover.jpg',
      'cover.jpeg',
      'cover.png',
      'albumart.jpg',
      'albumart.jpeg',
      'albumart.png',
      'front.jpg',
      'front.jpeg',
      'front.png',
    ];

    for (final name in candidates) {
      final file = File('$folderPath/$name');
      if (await file.exists()) {
        try {
          final bytes = await file.readAsBytes();
          final ext = name.split('.').last.toLowerCase();
          final mime = _mimeForExtension(ext);
          final base64 = base64Encode(bytes);
          return 'data:$mime;base64,$base64';
        } catch (_) {
          // Continuar con el siguiente candidato.
        }
      }
    }
    return '';
  }

  /// Devuelve el MIME type según la extensión de archivo.
  String _mimeForExtension(String ext) {
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'bmp':
        return 'image/bmp';
      default:
        return 'image/jpeg';
    }
  }
}
