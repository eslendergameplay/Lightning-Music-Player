import 'dart:io';

import 'package:audio_metadata_reader/audio_metadata_reader.dart' as metadata_reader;
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';
import 'package:lightning_player/infraestructure/services/metadata_writer_service.dart';

/// Servicio de lectura y escritura de metadatos de audio.
class AudioMetadataService {
  AudioMetadataService._();
  static final AudioMetadataService _instance = AudioMetadataService._();
  factory AudioMetadataService() => _instance;

  /// Formatos en los que `audio_metadata_reader` puede escribir tags.
  static const Set<String> _writableExtensions = <String>{
    'mp3',
    'm4a',
    'mp4',
    'flac',
    'wav',
    'ape',
  };

  /// Lectura síncrona: `audio_metadata_reader` abre el archivo con `openSync`.
  metadata_reader.AudioMetadata readMetadata(File file) =>
      metadata_reader.readMetadata(file);

  /// Escritura síncrona con callback: solo toca los campos indicados y
  /// conserva el resto de los tags del archivo.
  void updateMetadata(
    File file, {
    String? title,
    String? artist,
  }) =>
      metadata_reader.updateMetadata(file, (metadata) {
        if (title != null) metadata.setTitle(title);
        if (artist != null) metadata.setArtist(artist);
      });

  /// Edita título y/o artista de un audio de MediaStore sin borrar el archivo.
  ///
  /// El archivo se edita en el caché de la app y se devuelve al URI original
  /// después de que el usuario acepte el diálogo del sistema.
  Future<void> updateSongMetadata({
    required String id,
    required String filePath,
    String? title,
    String? artist,
  }) async {
    if (title == null && artist == null) {
      throw CustomError('No hay metadatos nuevos para guardar.', 400);
    }

    final dot = filePath.lastIndexOf('.');
    final extension = dot >= 0 && dot < filePath.length - 1
        ? filePath.substring(dot + 1).toLowerCase()
        : '';
    if (!_writableExtensions.contains(extension)) {
      throw CustomError(
        'Este formato no permite editar metadatos.',
        400,
      );
    }

    final writer = MetadataWriterService();
    if (!await writer.isWriteSupported) {
      throw CustomError(
        'La edición de metadatos requiere Android 11 o superior.',
        400,
      );
    }

    String? tempPath;
    try {
      tempPath = await writer.copyToCache(id);
      final file = File(tempPath);

      // El parseo y la escritura son síncronos en audio_metadata_reader;
      // se ejecutan antes de pedir permiso para no dejar un diálogo abierto
      // si el archivo no se puede editar.
      updateMetadata(file, title: title, artist: artist);

      final granted = await writer.requestWriteAccess(id);
      if (!granted) {
        throw CustomError('No diste permiso para modificar el archivo.', 403);
      }

      await writer.writeBack(id, tempPath);
    } on CustomError {
      rethrow;
    } catch (_) {
      throw CustomError('No se pudieron guardar los metadatos.', 500);
    } finally {
      if (tempPath != null) await writer.deleteTemp(tempPath);
    }
  }
}
