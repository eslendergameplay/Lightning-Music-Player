import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/presentation/providers/playlists/playlist_provider.dart';
import 'package:lightning_player/presentation/widgets/playlist_name_dialog.dart';

/// Abre una hoja para añadir la canción a una playlist.
Future<void> showAddToPlaylistSheet(
  BuildContext context,
  WidgetRef ref,
  Music song,
) {
  final pageContext = context;
  final notifier = ref.read(playlistProvider.notifier);

  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      return Consumer(
        builder: (context, ref, _) {
          final playlists = ref.watch(playlistProvider);

          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const ListTile(
                    title: Text(
                      'Agregar a una playlist',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  if (playlists.isEmpty)
                    const ListTile(
                      title: Text('Todavía no tienes playlists'),
                    ),
                  for (final playlist in playlists)
                    ListTile(
                      leading: const Icon(Icons.queue_music),
                      title: Text(playlist.name),
                      subtitle: Text('${playlist.songs.length} canciones'),
                      trailing: playlist.songs.any((s) => s.id == song.id)
                          ? const Icon(Icons.check, color: Colors.green)
                          : null,
                      onTap: () {
                        if (!playlist.songs.any((s) => s.id == song.id)) {
                          notifier.addSong(playlist.id, song);
                          ScaffoldMessenger.of(pageContext).showSnackBar(
                            SnackBar(
                              content: Text('Agregada a ${playlist.name}'),
                            ),
                          );
                        }
                        Navigator.of(sheetContext).pop();
                      },
                    ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.add),
                    title: const Text('Crear nueva playlist'),
                    onTap: () async {
                      Navigator.of(sheetContext).pop();
                      final name = await showPlaylistNameDialog(
                        pageContext,
                        title: 'Nueva playlist',
                      );
                      if (name == null) return;
                      final playlist = notifier.create(name);
                      notifier.addSong(playlist.id, song);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
