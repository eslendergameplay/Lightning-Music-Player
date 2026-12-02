import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/router/app_router_provider.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/providers/playlists/playlist_provider.dart';
import 'package:lightning_player/presentation/widgets/widgets.dart';

/// Página de playlists con barra superior propia.
class PlaylistsPage extends StatelessWidget {
  const PlaylistsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title: AppLocalizations.of(context).tabPlaylists),
      ),
      body: const PlaylistsView(),
    );
  }
}

/// Vista con las playlists guardadas en memoria.
class PlaylistsView extends ConsumerWidget {
  const PlaylistsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final playlists = ref.watch(playlistProvider);

    if (playlists.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(Icons.queue_music, size: 56, color: Colors.grey),
              const SizedBox(height: 12),
              Text(
                l10n.playlistsEmpty,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => createPlaylist(context, ref),
                icon: const Icon(Icons.add),
                label: Text(l10n.newPlaylist),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: playlists.length,
      itemBuilder: (context, index) {
        final playlist = playlists[index];
        return ListTile(
          leading: const CircleAvatar(child: Icon(Icons.queue_music)),
          title: Text(
            playlist.name,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          subtitle: Text(l10n.songCount(playlist.songs.length)),
          trailing: _buildMenu(context, ref, playlist),
          onTap: () {
            ref.read(appRouterProvider).push('/playlist/${playlist.id}');
          },
        );
      },
    );
  }

  Widget _buildMenu(BuildContext context, WidgetRef ref, Playlist playlist) {
    final l10n = AppLocalizations.of(context);

    return PopupMenuButton<String>(
      tooltip: l10n.options,
      onSelected: (value) async {
        if (value == 'rename') {
          await renamePlaylist(context, ref, playlist);
        } else if (value == 'delete') {
          await deletePlaylist(context, ref, playlist);
        }
      },
      itemBuilder: (context) => <PopupMenuEntry<String>>[
        PopupMenuItem<String>(
          value: 'rename',
          child: ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.edit, color: Colors.blue),
            title: Text(l10n.rename),
          ),
        ),
        PopupMenuItem<String>(
          value: 'delete',
          child: ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.delete, color: Colors.red),
            title: Text(l10n.delete),
          ),
        ),
      ],
    );
  }
}

/// Crea una playlist pidiendo su nombre.
Future<void> createPlaylist(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final name = await showPlaylistNameDialog(context, title: l10n.newPlaylist);
  if (name == null || !context.mounted) return;
  ref.read(playlistProvider.notifier).create(name);
}

/// Renombra una playlist existente.
Future<void> renamePlaylist(
  BuildContext context,
  WidgetRef ref,
  Playlist playlist,
) async {
  final l10n = AppLocalizations.of(context);
  final name = await showPlaylistNameDialog(
    context,
    title: l10n.renamePlaylist,
    initialValue: playlist.name,
  );
  if (name == null || !context.mounted) return;
  ref.read(playlistProvider.notifier).rename(playlist.id, name);
}

/// Elimina una playlist tras confirmarlo.
Future<void> deletePlaylist(
  BuildContext context,
  WidgetRef ref,
  Playlist playlist,
) async {
  final l10n = AppLocalizations.of(context);

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(l10n.deletePlaylist),
        content: Text(l10n.deletePlaylistConfirm(playlist.name)),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      );
    },
  );

  if (confirmed == true) {
    ref.read(playlistProvider.notifier).remove(playlist.id);
  }
}
