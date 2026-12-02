import 'package:flutter/widgets.dart';
import 'package:lightning_player/infraestructure/services/key_value_storage_service_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_locale_provider.g.dart';

/// Idioma elegido por el usuario.
///
/// Devuelve `null` cuando se debe seguir el idioma del sistema. El valor se
/// guarda en las preferencias para conservarlo entre sesiones.
@Riverpod(keepAlive: true)
class AppLocaleNotifier extends _$AppLocaleNotifier {
  static const String _key = 'app_locale';
  static const String _systemValue = 'system';

  @override
  Future<Locale?> build() async {
    final storage = KeyValueStorageServiceImpl();
    final saved = await storage.getValue<String>(_key);
    if (saved == null || saved.isEmpty || saved == _systemValue) {
      return null;
    }
    return Locale(saved);
  }

  /// Cambia el idioma de la app (null = idioma del sistema).
  Future<void> select(Locale? locale) async {
    final storage = KeyValueStorageServiceImpl();
    await storage.setKeyValue(_key, locale?.languageCode ?? _systemValue);
    state = AsyncValue.data(locale);
  }
}
