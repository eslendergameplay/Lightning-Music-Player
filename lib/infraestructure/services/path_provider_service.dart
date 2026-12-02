import 'package:path_provider/path_provider.dart';

/// Servicio de rutas del sistema.
class PathProviderService {
  PathProviderService._();
  static final PathProviderService _instance = PathProviderService._();
  factory PathProviderService() => _instance;

  Future<String> get documentsPath async =>
      (await getApplicationDocumentsDirectory()).path;
  Future<String?> get externalStoragePath async =>
      (await getExternalStorageDirectory())?.path;
  Future<String> get tempPath async => (await getTemporaryDirectory()).path;
}
