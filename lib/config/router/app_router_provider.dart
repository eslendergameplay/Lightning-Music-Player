import 'package:go_router/go_router.dart';
import 'package:lightning_player/presentation/pages/artist_detail/artist_detail_page.dart';
import 'package:lightning_player/presentation/pages/artists/artists_page.dart';
import 'package:lightning_player/presentation/pages/folders/folders_page.dart';
import 'package:lightning_player/presentation/pages/library/library_page.dart';
import 'package:lightning_player/presentation/pages/player/player_page.dart';
import 'package:lightning_player/presentation/pages/playlist_detail/playlist_detail_page.dart';
import 'package:lightning_player/presentation/pages/playlists/playlists_page.dart';
import 'package:lightning_player/presentation/pages/settings/settings_page.dart';
import 'package:lightning_player/presentation/pages/songs_list/songs_list_page.dart';
import 'package:lightning_player/presentation/pages/splash/splash_page.dart';
import 'package:lightning_player/presentation/pages/terms/terms_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router_provider.g.dart';

@Riverpod(keepAlive: true)
class AppRouterNotifier extends _$AppRouterNotifier {
  @override
  GoRouter build() {
    return GoRouter(
      initialLocation: '/splash',
      routes: <GoRoute>[
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashPage(),
        ),
        GoRoute(
          path: '/library',
          builder: (context, state) {
            final tab = int.tryParse(state.uri.queryParameters['tab'] ?? '') ?? 0;
            final library = LibraryPage(initialTab: tab);
            return library;
          },
        ),
        GoRoute(
          path: '/folders',
          builder: (context, state) => const FoldersPage(),
        ),
        GoRoute(
          path: '/artists',
          builder: (context, state) => const ArtistsPage(),
        ),
        GoRoute(
          path: '/artist/:artist',
          builder: (context, state) {
            final artist = state.pathParameters['artist'] ?? '';
            return ArtistDetailPage(artist: artist);
          },
        ),
        GoRoute(
          path: '/songs',
          builder: (context, state) => const SongsListPage(),
        ),
        GoRoute(
          path: '/playlists',
          builder: (context, state) => const PlaylistsPage(),
        ),
        GoRoute(
          path: '/playlist/:id',
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? '';
            return PlaylistDetailPage(playlistId: id);
          },
        ),
        GoRoute(
          path: '/player',
          builder: (context, state) => const PlayerPage(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsPage(),
        ),
        GoRoute(
          path: '/terms',
          builder: (context, state) => const TermsPage(),
        ),
      ],
    );
  }
}
