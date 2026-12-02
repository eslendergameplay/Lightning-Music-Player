import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/router/app_router_provider.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/helpers/open_player.dart';
import 'package:lightning_player/presentation/pages/playlists/playlists_page.dart';
import 'package:lightning_player/presentation/providers/playlists/playlist_provider.dart';
import 'package:lightning_player/presentation/widgets/widgets.dart';

/// Detalle de una playlist con sus canciones.
class PlaylistDetailPage extends ConsumerWidget {
  final String playlistId;

  const PlaylistDetailPage({super.key, required this.playlistId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final playlist = _findPlaylist(ref.watch(playlistProvider));

    if (playlist == null) {
      return Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: CustomAppBar(title: l10n.playlistTitle),
        ),
        body: Center(child: Text(l10n.playlistGone)),
      );
    }

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(
          title: playlist.name,
          actions: <Widget>[
            _buildMenu(context, ref, playlist),
          ],
        ),
      ),
      body: playlist.songs.isEmpty
          ? Center(
              child: Text(
                l10n.playlistNoSongs,
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              itemCount: playlist.songs.length,
              itemBuilder: (context, index) {
                final song = playlist.songs[index];
                return SongItemWidget(
                  song: song,
                  onTap: () => openPlayer(
                    ref,
                    song,
                    queue: playlist.songs,
                    initialIndex: index,
                    repeatOne: false,
                    autoPlay: true,
                    playlistId: playlist.id,
                    playlistName: playlist.name,
                  ),
                  onDelete: () => _removeSong(ref, song),
                );
              },
            ),
    );
  }

  Playlist? _findPlaylist(List<Playlist> playlists) {
    for (final playlist in playlists) {
      if (playlist.id == playlistId) return playlist;
    }
    return null;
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
          final stillExists =
              ref.read(playlistProvider.notifier).byId(playlist.id) != null;
          final router = ref.read(appRouterProvider);
          if (!stillExists && router.canPop()) router.pop();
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

  Future<void> _removeSong(WidgetRef ref, Music song) async {
    ref.read(playlistProvider.notifier).removeSong(playlistId, song.id);
  }
}
