import 'dart:convert';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/router/app_router_provider.dart';
import 'package:lightning_player/config/theme/app_theme.dart';
import 'package:lightning_player/presentation/providers/player/player_provider.dart';
import 'package:lightning_player/presentation/widgets/custom_app_bar.dart';

/// Pantalla de reproductor de música.
class PlayerPage extends ConsumerStatefulWidget {
  const PlayerPage({super.key});

  @override
  ConsumerState<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends ConsumerState<PlayerPage> {
  int _bottomNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    final playerState = ref.watch(playerProvider);
    final currentSong = playerState.currentSong;
    final hasPlaylist = playerState.queue.isNotEmpty;

    return Scaffold(
      appBar: CustomAppBar(
        title: playerState.playlistName ?? 'Reproductor',
        onBack: () {
          final router = ref.read(appRouterProvider);
          if (router.canPop()) router.pop();
        },
        actions: [
          if (hasPlaylist)
            IconButton(
              icon: const Icon(Icons.queue_music),
              tooltip: 'Canciones de la playlist',
              onPressed: () => _mostrarBottomSheetPlaylist(context, ref),
            ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const SizedBox(height: 24),
              // Superficie del reproductor: disco, barra, título, artista y botones.
              _SuperficieReproductor(playerState: playerState),
              const SizedBox(height: 6),
              // Fuera de la superficie: letras y resto de información.
              _Lyrics(currentSong: currentSong),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _bottomNavIndex,
        onTap: (index) {
          setState(() {
            _bottomNavIndex = index;
          });
          if (index == 0) {
            _mostrarDialogoEqualizer(context, ref);
          } else if (index == 1) {
            if (!hasPlaylist) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No hay playlist activa')),
              );
              return;
            }
            _mostrarBottomSheetPlaylist(context, ref);
          }
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.equalizer),
            label: 'Equalizer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.queue_music),
            label: 'Playlist',
          ),
        ],
        selectedItemColor: AppTheme.tealAccent,
        unselectedItemColor: Colors.grey,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  /// Dialogo del equalizer con perfiles de audio (a futuro se conecta al ecualizador real).
  void _mostrarDialogoEqualizer(BuildContext context, WidgetRef ref) {
    final perfiles = const <Map<String, String>>[
      {'nombre': 'Normal', 'subtitulo': 'Ecualización plana por defecto'},
      {'nombre': 'Bass Boost', 'subtitulo': 'Refuerza los graves'},
      {'nombre': 'Vocal', 'subtitulo': 'Resalta las voces'},
      {'nombre': 'Treble Boost', 'subtitulo': 'Refuerza los agudos'},
      {'nombre': 'Flat', 'subtitulo': 'Respuesta plana'},
    ];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Equalizer'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: perfiles.length,
              itemBuilder: (context, index) {
                final perfil = perfiles[index];
                final esSeleccionado =
                    ref.read(playerProvider).equalizerProfile == perfil['nombre'];
                return ListTile(
                  leading: CircleAvatar(
                    child: Icon(
                      Icons.equalizer,
                      color: esSeleccionado
                          ? AppTheme.tealAccent
                          : Colors.grey,
                    ),
                  ),
                  title: Text(
                    perfil['nombre'] ?? '',
                    style: TextStyle(
                      fontWeight: esSeleccionado ? FontWeight.w600 : null,
                      color: esSeleccionado ? AppTheme.tealAccent : null,
                    ),
                  ),
                  subtitle: Text(perfil['subtitulo'] ?? ''),
                  trailing: esSeleccionado
                      ? const Icon(Icons.check_circle, color: AppTheme.tealAccent)
                      : null,
                  onTap: () {
                    ref.read(playerProvider.notifier).setEqualizerProfile(
                          perfil['nombre']!,
                        );
                    Navigator.pop(dialogContext);
                  },
                );
              },
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  /// Sheet desplegable desde abajo con las canciones de la playlist activa.
  void _mostrarBottomSheetPlaylist(BuildContext context, WidgetRef ref) {
    final playerState = ref.read(playerProvider);
    final songs = playerState.queue;
    final currentIndex = playerState.currentIndex;

    if (songs.isEmpty) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          initialChildSize: 0.55,
          minChildSize: 0.35,
          maxChildSize: 0.90,
          expand: false,
          builder: (_, controller) => Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.onSurface
                          .withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    playerState.playlistName ?? 'Canciones de la playlist',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    controller: controller,
                    itemCount: songs.length,
                    itemBuilder: (context, index) {
                      final song = songs[index];
                      final isCurrent = index == currentIndex;
                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: _CancionImagen(song: song),
                        ),
                        title: Text(
                          song.title,
                          style: TextStyle(
                            color: isCurrent
                                ? AppTheme.tealAccent
                                : Theme.of(context).colorScheme.onSurface,
                            fontWeight: isCurrent ? FontWeight.w600 : null,
                          ),
                        ),
                        subtitle: Text(
                          song.artist,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface
                                .withValues(alpha: 0.7),
                            fontSize: 13,
                          ),
                        ),
                        trailing: isCurrent
                            ? const Icon(Icons.check_circle,
                                color: AppTheme.tealAccent)
                            : null,
                        onTap: () {
                          Navigator.pop(sheetContext);
                          ref.read(playerProvider.notifier).playAt(index);
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Superficie del reproductor: disco + barra de progreso (Row), título + artista
/// (Column) y botones de repetición, reproducción y cola.
class _SuperficieReproductor extends ConsumerWidget {
  final PlayerState playerState;

  const _SuperficieReproductor({required this.playerState});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final size = MediaQuery.of(context).size;
    final currentSong = playerState.currentSong;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(60)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          // Row: disco a la izquierda, barra de progreso a la derecha.
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              _ImagenDisco(currentSong: currentSong),
              const SizedBox(width: 16),
              Expanded(child: _BarraProgreso(playerState: playerState)),
            ],
          ),
          const SizedBox(height: 24),
          // Column: título y artista.
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                currentSong?.title ?? 'Sin título',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                currentSong?.artist ?? 'Artista desconocido',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.8),
                ),
              ),
              if (playerState.playlistName != null) ...[
                const SizedBox(height: 4),
                Text(
                  playerState.playlistName!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.6),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 28),
          // Botones: repetición, reproducción y cola.
          SizedBox(
            width: size.width * 0.85,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _BotonRepetir(playerState: playerState),
                const SizedBox(width: 16),
                SizedBox(
                  width: size.width * 0.20,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.tealAccent,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                    onPressed: () {
                      ref.read(playerProvider.notifier).togglePlayPause();
                    },
                    child: Icon(
                      playerState.isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 36,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                if (playerState.queue.isNotEmpty)
                  _BotonCola(
                    onPressed: () => Navigator.of(context).pop(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Ícono de repetición: alterna entre "repetir una" y "repetir todas".
class _BotonRepetir extends ConsumerWidget {
  final PlayerState playerState;

  const _BotonRepetir({required this.playerState});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(playerProvider.notifier);
    final isRepeatOne = playerState.repeatOne;

    return IconButton(
      icon: Icon(isRepeatOne ? Icons.repeat_one : Icons.repeat),
      tooltip: isRepeatOne ? 'Repetir canción' : 'Repetir playlist',
      onPressed: () => notifier.toggleRepeat(),
      iconSize: 32,
      color: Theme.of(context).colorScheme.onSurface,
    );
  }
}

/// Ícono de cola: abre el panel de canciones de la playlist.
class _BotonCola extends StatelessWidget {
  final VoidCallback onPressed;

  const _BotonCola({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.queue_music),
      tooltip: 'Ver canciones',
      onPressed: onPressed,
      iconSize: 32,
      color: Theme.of(context).colorScheme.onSurface,
    );
  }
}

/// Imagen de una canción en lista (portada o imagen por defecto).
class _CancionImagen extends StatelessWidget {
  final Music song;

  const _CancionImagen({required this.song});

  @override
  Widget build(BuildContext context) {
    final artwork = song.artwork;
    final hasArtwork = artwork.isNotEmpty && artwork.startsWith('data:');
    final size = 48.0;
    return SizedBox(
      width: size,
      height: size,
      child: hasArtwork
          ? Image.memory(
              base64Decode(artwork.split(',').last),
              width: size,
              height: size,
              fit: BoxFit.cover,
            )
          : Image.asset(
              'assets/splash_dark.png',
              width: size,
              height: size,
              fit: BoxFit.cover,
            ),
    );
  }
}

/// Letras y resto de información (fuera de la superficie).
class _Lyrics extends ConsumerWidget {
  final Music? currentSong;

  const _Lyrics({this.currentSong});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lyrics = <String>[];

    if (currentSong != null) {
      lyrics.add('No hay letras disponibles para esta canción');
      lyrics.add('');
      lyrics.add('Reproduciendo: ${currentSong?.title ?? ''}');
      lyrics.add('Artista: ${currentSong?.artist ?? ''}');
    } else {
      lyrics.add('Selecciona una canción para ver las letras');
    }

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.30,
      child: ListWheelScrollView(
        physics: const BouncingScrollPhysics(),
        itemExtent: 42,
        diameterRatio: 1.5,
        children: lyrics
            .map(
              (lyric) => Center(
                child: Text(
                  lyric,
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.onSurface
                        .withValues(alpha: 0.6),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _ImagenDisco extends ConsumerWidget {
  final Music? currentSong;

  const _ImagenDisco({this.currentSong});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPlaying = ref.watch(playerProvider.select((s) => s.isPlaying));

    final discoSize = (MediaQuery.of(context).size.width * 0.70).clamp(180.0, 260.0);
    final imageSize = discoSize - 28; // padding 14 * 2
    final artwork = currentSong?.artwork ?? '';
    final hasArtwork = artwork.isNotEmpty && artwork.startsWith('data:');

    return Container(
      padding: const EdgeInsets.all(14),
      width: discoSize,
      height: discoSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(discoSize / 2),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          colors: [Color(0xFF484750), Color(0xFF1E1C24)],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(discoSize / 2),
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            // Solo gira la imagen (artwork o imagen por defecto); el borde negro queda fijo.
            SpinPerfect(
              animate: isPlaying,
              infinite: true,
              duration: const Duration(seconds: 10),
              child: hasArtwork
                  ? _buildArtworkImage(artwork, imageSize)
                  : _DefaultDiscImage(size: imageSize),
            ),
            // Borde negro - exterior (no gira)
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            // Borde negro - interior (no gira)
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C25),
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArtworkImage(String artworkData, double imageSize) {
    try {
      final parts = artworkData.split(',');
      final base64 = parts.last;
      return Image.memory(
        base64Decode(base64),
        width: imageSize,
        height: imageSize,
        fit: BoxFit.cover,
      );
    } catch (_) {
      return _DefaultDiscImage(size: imageSize);
    }
  }
}

class _DefaultDiscImage extends ConsumerWidget {
  final double size;

  const _DefaultDiscImage({required this.size});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = MediaQuery.of(context).platformBrightness;
    final isDark = brightness == Brightness.dark;
    final splashAsset = isDark
        ? 'assets/splash_dark.png'
        : 'assets/splash_light.png';

    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: Image.asset(
        splashAsset,
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _BarraProgreso extends ConsumerWidget {
  final PlayerState playerState;

  const _BarraProgreso({required this.playerState});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final position = ref.watch(playerProvider).position;
    final duration = ref.watch(playerProvider).duration ?? Duration.zero;
    // Al terminar la canción la barra vuelve a su posición inicial.
    final positionMostrada =
        (duration > Duration.zero && position >= duration)
            ? Duration.zero
            : position;
    final porcentaje = duration.inSeconds > 0
        ? positionMostrada.inSeconds / duration.inSeconds
        : 0.0;

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final estilo = TextStyle(
      color: colorScheme.onSurface.withValues(alpha: 0.4),
    );

    final screenHeight = MediaQuery.of(context).size.height;
    final barHeight = (screenHeight * 0.40).clamp(120.0, 200.0);
    final barraHeight = (barHeight * 0.4).clamp(60.0, 100.0);

    return SizedBox(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(_formatDuration(duration), style: estilo),
          const SizedBox(height: 10),
          SizedBox(
            height: barraHeight,
            child: Stack(
              children: <Widget>[
                Container(
                  width: 3,
                  color: colorScheme.onSurface.withValues(alpha: 0.1),
                ),
                Positioned(
                  bottom: 0,
                  child: Container(
                    width: 3,
                    height: barraHeight * porcentaje.clamp(0.0, 1.0),
                    color: AppTheme.tealAccent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(_formatDuration(positionMostrada), style: estilo),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
