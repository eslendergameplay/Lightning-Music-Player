import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'folders_provider.g.dart';

/// Carpetas de audio detectadas en el dispositivo.
@Riverpod(keepAlive: true)
class AudioFolders extends _$AudioFolders {
  @override
  Future<List<AudioFolder>> build() async {
    final repo = ref.watch(audioRepositoryProvider);
    return repo.loadAudioFolders();
  }

  /// Vuelve a escanear las carpetas del dispositivo.
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(audioRepositoryProvider).loadAudioFolders(),
    );
  }
}

/// Carpetas elegidas por el usuario para la biblioteca.
///
/// Una lista vacía significa que se usan todas las carpetas del dispositivo.
@Riverpod(keepAlive: true)
class SelectedFolders extends _$SelectedFolders {
  static const String _key = 'selected_audio_folders';

  @override
  Future<List<String>> build() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? <String>[];
  }

  /// Marca o desmarca una carpeta y devuelve la nueva selección.
  Future<List<String>> toggle(String path, List<String> allPaths) async {
    final stored = state.value ?? <String>[];
    final current = stored.isEmpty ? allPaths.toSet() : stored.toSet();

    if (current.contains(path)) {
      if (current.length <= 1) return stored;
      current.remove(path);
    } else {
      current.add(path);
    }

    final allSelected = current.length == allPaths.length;
    return _save(allSelected ? <String>[] : current.toList());
  }

  /// Selecciona todas las carpetas del dispositivo.
  Future<List<String>> selectAll() => _save(<String>[]);

  Future<List<String>> _save(List<String> folders) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, folders);
    state = AsyncData(folders);
    return folders;
  }
}
