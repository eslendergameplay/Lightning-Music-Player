
import 'package:lightning_player/config/theme/app_theme_preference.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:lightning_player/infraestructure/services/services.dart';

part 'app_theme_provider.g.dart';

@Riverpod(keepAlive: true)
class AppThemeNotifier extends _$AppThemeNotifier {
  @override
  Future<AppThemePreference> build() async {
    final storage = KeyValueStorageServiceImpl();
    final saved = await storage.getValue<String>('theme_mode');
    if (saved != null) {
      return AppThemePreference.values.byName(saved);
    }
    return AppThemePreference.system;
  }

  Future<void> setThemePreference(AppThemePreference preference) async {
    final storage = KeyValueStorageServiceImpl();
    await storage.setKeyValue('theme_mode', preference.name);
    state = AsyncValue.data(preference);
  }

  /// Mantiene compatibilidad con el toggle actual (usa solo light/dark).
  Future<void> toggleDarkMode() async {
    final current = state.maybeWhen(
      data: (d) => d,
      orElse: () => AppThemePreference.system,
    );
    final next = current == AppThemePreference.light
        ? AppThemePreference.dark
        : AppThemePreference.light;
    await setThemePreference(next);
  }
}