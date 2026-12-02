import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/router/app_router_provider.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:lightning_player/presentation/providers/player/player_provider.dart';

/// Carga una canción en el reproductor y abre la pantalla de reproducción.
///
/// Si se pasan [queue], [playlistId] y [playlistName], se carga la playlist
/// completa empezando en [initialIndex]; de lo contrario se carga solo la
/// canción y se activa el modo "repetir una".
///
/// Cuando [queue] tiene más de una canción y no se pasa [playlistName], se
/// usa un nombre genérico para que el reproductor muestre correctamente el
/// contexto de playlist (iconos de cola, repetición, etc.).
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

  if (queue != null && queue.isNotEmpty) {
    await ref.read(playerProvider.notifier).loadPlaylist(
      songs: queue,
      initialIndex: initialIndex,
      repeatOne: repeatOne,
      playlistId: playlistId,
      playlistName: playlistName ??
          (queue.length > 1 ? 'Todas las canciones' : null),
      autoPlay: autoPlay,
    );
  } else {
    await ref.read(playerProvider.notifier).loadSong(song);
  }

  ref.read(appRouterProvider).push('/player');
}
