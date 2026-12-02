import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/presentation/helpers/open_player.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:lightning_player/presentation/widgets/widgets.dart';

/// Página de canciones con barra superior propia.
class SongsListPage extends StatelessWidget {
  const SongsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: const CustomAppBar(title: 'Canciones'),
      ),
      body: const SongsView(),
    );
  }
}

/// Vista con todas las canciones de la biblioteca.
class SongsView extends ConsumerWidget {
  const SongsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(audioProvider);

    if (audioState.isLoading && audioState.songs.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (audioState.message?.isNotEmpty == true && audioState.songs.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(Icons.error_outline, size: 56, color: Colors.orange),
              const SizedBox(height: 12),
              Text(
                audioState.message!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => ref
                    .read(audioProvider.notifier)
                    .loadSongs(),
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    if (audioState.songs.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            audioState.message?.isNotEmpty == true
                ? audioState.message!
                : 'No hay canciones. Elige carpetas con música en la pestaña Carpetas.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: audioState.songs.length,
      itemBuilder: (context, index) {
        final song = audioState.songs[index];
        return SongItemWidget(
          song: song,
          onTap: () => openPlayer(
            ref,
            song,
            queue: audioState.songs,
            initialIndex: index,
            repeatOne: false,
            playlistName: 'Todas las canciones',
          ),
          onAddToPlaylist: () => showAddToPlaylistSheet(context, ref, song),
          onEdit: () => _editSongDialog(context, ref, song),
          onDelete: () => _removeSong(context, ref, song),
        );
      },
    );
  }
}

/// Abre el diálogo para editar título y artista.
Future<void> _editSongDialog(
  BuildContext context,
  WidgetRef ref,
  Music song,
) {
  final notifier = ref.read(audioProvider.notifier);

  return showSongMetadataDialog(
    context,
    title: song.title,
    artist: song.artist,
    onSave: (title, artist) => notifier.editSongMetadata(
      id: song.id,
      title: title,
      artist: artist,
    ),
  );
}

Future<void> _removeSong(
  BuildContext context,
  WidgetRef ref,
  Music song,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Ocultar canción'),
        content: const Text(
          'Se ocultará de la lista hasta que recargues la biblioteca. '
          'El archivo no se borra del dispositivo.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Ocultar'),
          ),
        ],
      );
    },
  );

  if (confirmed == true) {
    await ref.read(audioProvider.notifier).deleteSong(song.id);
  }
}
