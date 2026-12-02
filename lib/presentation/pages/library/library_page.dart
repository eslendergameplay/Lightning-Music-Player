import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/pages/artists/artists_page.dart';
import 'package:lightning_player/presentation/pages/folders/folders_page.dart';
import 'package:lightning_player/presentation/pages/playlists/playlists_page.dart';
import 'package:lightning_player/presentation/pages/songs_list/songs_list_page.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:lightning_player/presentation/providers/folders/folders_provider.dart';
import 'package:lightning_player/presentation/providers/library/library_tab_provider.dart';
import 'package:lightning_player/presentation/widgets/widgets.dart';

/// Página principal con navegación inferior y menú lateral.
///
/// `initialTab` permite abrir la biblioteca directamente en una pestaña
/// (por ejemplo, Artistas al tocar la notificación).
class LibraryPage extends ConsumerStatefulWidget {
  final int initialTab;

  const LibraryPage({super.key, this.initialTab = 0});

  @override
  ConsumerState<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends ConsumerState<LibraryPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(libraryTabProvider.notifier).select(widget.initialTab);
      _initialLoad();
    });
  }

  Future<void> _initialLoad() async {
    try {
      await ref.read(audioFoldersProvider.future);
    } catch (_) {
      // El error se muestra dentro de la vista de carpetas.
    }
    final selected = await ref.read(selectedFoldersProvider.future);
    try {
      await ref.read(audioProvider.notifier).loadSongs(folders: selected);
    } catch (_) {
      // loadSongs ya deja el mensaje en audioState; la vista lo muestra.
    }
  }

  Future<void> _reload() async {
    await ref.read(audioFoldersProvider.notifier).refresh();
    final selected = await ref.read(selectedFoldersProvider.future);
    await ref.read(audioProvider.notifier).loadSongs(folders: selected);
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(libraryTabProvider);
    final l10n = AppLocalizations.of(context);
    final titles = <String>[
      l10n.tabFolders,
      l10n.tabArtists,
      l10n.tabPlaylists,
      l10n.tabSongs,
    ];

    return Scaffold(
      drawer: const DrawerWidget(),
      appBar: AppBar(
        title: Text(titles[selectedIndex.clamp(0, titles.length - 1)]),
        centerTitle: true,
        actions: <Widget>[
          IconButton(
            tooltip: l10n.refreshTooltip,
            icon: const Icon(Icons.refresh),
            onPressed: _reload,
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: const <Widget>[
          FoldersView(),
          ArtistsView(),
          PlaylistsView(),
          SongsView(),
        ],
      ),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: selectedIndex,
        onTap: (index) {
          ref.read(libraryTabProvider.notifier).select(index);
        },
      ),
    );
  }
}
