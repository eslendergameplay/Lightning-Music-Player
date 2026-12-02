import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/helpers/open_player.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:lightning_player/presentation/widgets/widgets.dart';

/// Detalle de un artista con lista de sus canciones.
class ArtistDetailPage extends ConsumerWidget {
  final String artist;

  const ArtistDetailPage({super.key, required this.artist});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final audioState = ref.watch(audioProvider);
    // `unknown` es el valor de datos para artista vacío.
    final title =
        artist.isEmpty || artist.toLowerCase() == 'unknown'
            ? l10n.unknownArtist
            : artist;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title: title),
      ),
      body: _buildBody(context, ref, audioState),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, AudioState state) {
    final l10n = AppLocalizations.of(context);
    final artistSongs = state.songs
        .where((s) => s.artist.toLowerCase() == artist.toLowerCase())
        .toList();

    if (artistSongs.isEmpty) {
      return Center(child: Text(l10n.artistNoSongs));
    }

    return ListView.builder(
      itemCount: artistSongs.length,
      itemBuilder: (context, index) {
        final song = artistSongs[index];
        return SongItemWidget(
          song: song,
          onTap: () => openPlayer(
            ref,
            song,
            queue: artistSongs,
            initialIndex: index,
            repeatOne: false,
            playlistName: artist,
          ),
          onAddToPlaylist: () => showAddToPlaylistSheet(context, ref, song),
          onEdit: () => _editSongDialog(context, ref, song),
          onDelete: () => _removeSong(context, ref, song),
        );
      },
    );
  }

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
    final l10n = AppLocalizations.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.hideSongTitle),
          content: Text(l10n.hideSongBody),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.hideAction),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await ref.read(audioProvider.notifier).deleteSong(song.id);
    }
  }
}
