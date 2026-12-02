import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/router/app_router_provider.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:lightning_player/presentation/widgets/widgets.dart';

/// Página de artistas con barra superior propia.
class ArtistsPage extends StatelessWidget {
  const ArtistsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title: AppLocalizations.of(context).tabArtists),
      ),
      body: const ArtistsView(),
    );
  }
}

/// Vista con la lista de artistas de la biblioteca.
class ArtistsView extends ConsumerWidget {
  const ArtistsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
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
                label: Text(l10n.retry),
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
                : l10n.artistsEmpty,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final artists = _uniqueArtists(audioState.songs);

    return ListView.builder(
      itemCount: artists.length,
      itemBuilder: (context, index) {
        final artist = artists[index];
        return ArtistItemWidget(
          artist: artist,
          onTap: () {
            ref
                .read(appRouterProvider)
                .push('/artist/${Uri.encodeComponent(artist)}');
          },
        );
      },
    );
  }

  List<String> _uniqueArtists(List<Music> songs) {
    final artists = <String>{};
    for (final song in songs) {
      artists.add(song.artist.isEmpty ? 'unknown' : song.artist);
    }
    final sorted = artists.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return sorted;
  }
}
