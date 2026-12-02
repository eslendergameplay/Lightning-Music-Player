import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'permission_service.g.dart';

/// Servicio de gestión de permisos de almacenamiento y audio.
class PermissionService {
  PermissionService._();
  static final PermissionService _instance = PermissionService._();
  factory PermissionService() => _instance;

  /// Verifica si el permiso de audio está concedido (Android 13+ o ≤12).
  Future<bool> isAudioPermissionGranted() async {
    if (await Permission.audio.isGranted) return true;
    return Permission.storage.isGranted;
  }

  /// Verifica el permiso de notificaciones (Android 13+).
  Future<bool> isNotificationPermissionGranted() async {
    return Permission.notification.isGranted;
  }

  /// Pide el permiso de notificaciones solo cuando aún no está concedido.
  Future<bool> ensureNotificationPermission() async {
    if (await isNotificationPermissionGranted()) return true;
    final status = await Permission.notification.request();
    return status.isGranted;
  }

  /// Verifica si el permiso de almacenamiento está concedido.
  Future<bool> isStoragePermissionGranted() async {
    return Permission.storage.isGranted;
  }

  /// Garantiza el permiso de audio pidiéndolo solo si aún no está concedido.
  Future<bool> ensureAudioPermission() async {
    if (await isAudioPermissionGranted()) return true;
    return requestAudioPermission();
  }

  /// Solicita el permiso de audio adecuado según la versión de Android.
  Future<bool> requestAudioPermission() async {
    final statuses = await <Permission>[
      Permission.audio,
      Permission.storage,
    ].request();
    return statuses.values.any((status) => status.isGranted);
  }

  /// Solicita el permiso de almacenamiento al usuario.
  Future<bool> requestStoragePermission() async {
    final status = await Permission.storage.request();
    return status.isGranted;
  }

  /// Verifica y solicita los permisos necesarios para acceder al audio.
  Future<bool> checkAndRequestAudioPermissions() async {
    return ensureAudioPermission();
  }

  /// Abre la configuración de la aplicación en el sistema.
  Future<bool> openSettings() async {
    return openAppSettings();
  }
}

/// Proveedor de Riverpod para el servicio de permisos de audio.
@Riverpod(keepAlive: true)
PermissionService permissionService(Ref ref) {
  return PermissionService();
}
