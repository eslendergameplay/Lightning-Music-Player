import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/router/app_router_provider.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:lightning_player/presentation/providers/player/player_provider.dart';

/// Indica si dos colas contienen las mismas canciones en el mismo orden.
bool _mismaCola(List<Music> actual, List<Music> nueva) {
  if (actual.length != nueva.length) return false;
  for (int i = 0; i < actual.length; i++) {
    if (actual[i].id != nueva[i].id) return false;
  }
  return true;
}

/// Carga una canción en el reproductor y abre la pantalla de reproducción.
///
/// Si se pasan [queue], [playlistId] y [playlistName], se carga la playlist
/// completa empezando en [initialIndex]; de lo contrario se carga solo la
/// canción y se activa el modo "repetir una".
///
/// Cuando [queue] tiene más de una canción y no se pasa [playlistName], se
/// usa un nombre genérico para que el reproductor muestre correctamente el
/// contexto de playlist (iconos de cola, repetición, etc.).
///
/// Si la canción ya pertenece a la cola activa solo se salta a ella
/// ([PlayerNotifier.playAt]); no se recarga toda la playlist, porque
/// reiniciar la cola detenía el reproductor y la UI quedaba desincronizada.
///
/// La navegación NO espera a que el audio termine de cargar: `just_audio`
/// puede tardar segundos con colas grandes y el primer toque parecía no
/// responder, obligando a tocar la canción dos veces.
Future<void> openPlayer(
  WidgetRef ref,
  Music song, {
  List<Music>? queue,
  int initialIndex = 0,
  bool repeatOne = true,
  bool autoPlay = true,
  String? playlistId,
  String? playlistName,
}) async {
  ref.read(audioProvider.notifier).setCurrentSong(song);

  final router = ref.read(appRouterProvider);
  final notifier = ref.read(playerProvider.notifier);
  final actual = ref.read(playerProvider);

  final bool esMismaPlaylist = queue != null &&
      queue.isNotEmpty &&
      _mismaCola(actual.queue, queue) &&
      (playlistName == null ||
          actual.playlistName == playlistName ||
          (playlistId != null && actual.playlistId == playlistId));

  final Future<void> carga;
  if (esMismaPlaylist) {
    // La canción ya está en la cola: solo se salta a su índice.
    final index = actual.queue.indexWhere((s) => s.id == song.id);
    if (index < 0 || actual.currentSong?.id == song.id) {
      carga = Future<void>.value();
    } else {
      carga = notifier.playAt(index);
    }
  } else if (queue != null && queue.isNotEmpty) {
    carga = notifier.loadPlaylist(
      songs: queue,
      initialIndex: initialIndex,
      repeatOne: repeatOne,
      playlistId: playlistId,
      playlistName:
          playlistName ?? (queue.length > 1 ? 'Todas las canciones' : null),
      autoPlay: autoPlay,
    );
  } else {
    carga = notifier.loadSong(song);
  }

  // Si ya estamos en el reproductor no se apila otra pantalla igual.
  if (router.state.uri.path != '/player') router.push('/player');

  await carga;
}
