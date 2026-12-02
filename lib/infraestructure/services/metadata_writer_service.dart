import 'package:flutter/services.dart';
import 'package:lightning_player/config/helpers/app_l10n.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';

/// Puente con el código nativo que escribe metadatos usando MediaStore.
///
/// El archivo nunca se modifica directamente desde Dart: se copia al caché de
/// la app, se edita allí y se devuelve al URI original tras la confirmación
/// del sistema (Android 11+).
class MetadataWriterService {
  static const MethodChannel _channel = MethodChannel('lightning_player/metadata');

  static final MetadataWriterService _instance = MetadataWriterService._();

  factory MetadataWriterService() => _instance;

  MetadataWriterService._();

  /// `true` cuando el dispositivo soporta `MediaStore.createWriteRequest`.
  Future<bool> get isWriteSupported => _invoke<bool>('isWriteSupported');

  /// Copia el audio identificado por [id] al caché y devuelve su ruta.
  Future<String> copyToCache(String id) => _invoke<String>(
        'copyToCache',
        <String, Object?>{'id': id},
      );

  /// Muestra el diálogo del sistema para autorizar la modificación del audio.
  Future<bool> requestWriteAccess(String id) => _invoke<bool>(
        'requestWriteAccess',
        <String, Object?>{'id': id},
      );

  /// Copia el archivo editado de vuelta al URI de MediaStore.
  Future<void> writeBack(String id, String path) async {
    await _invoke<bool>(
      'writeBack',
      <String, Object?>{'id': id, 'path': path},
    );
  }

  /// Borra el temporal. Nunca lanza: es limpieza best-effort.
  Future<void> deleteTemp(String path) async {
    try {
      await _channel.invokeMethod<bool>(
        'deleteTemp',
        <String, Object?>{'path': path},
      );
    } catch (_) {
      // El sistema limpiará el caché; no debe fallar la edición por esto.
    }
  }

  Future<T> _invoke<T>(String method, [Map<String, Object?>? arguments]) async {
    try {
      final result = await _channel.invokeMethod<T>(method, arguments);
      if (result == null) {
        throw CustomError(appL10n.errorDeviceNoResponse, 500);
      }
      return result;
    } on CustomError {
      rethrow;
    } on PlatformException catch (e) {
      // Los mensajes del canal se sustituyen por texto genérico: un error del
      // sistema podría incluir rutas o identificadores del dispositivo.
      throw CustomError(_publicMessage(e.code), 500);
    } on MissingPluginException {
      throw CustomError(
        appL10n.errorWriteUnavailable,
        501,
      );
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  String _publicMessage(String code) => switch (code) {
        'invalid_id' => appL10n.errorInvalidAudioId,
        'read_error' => appL10n.errorReadAudio,
        'permission_error' => appL10n.errorPermissionWrite,
        'write_error' => appL10n.errorSaveMetadata,
        'delete_error' => appL10n.errorCleanTemp,
        _ => appL10n.errorWriteOperation,
      };
}
