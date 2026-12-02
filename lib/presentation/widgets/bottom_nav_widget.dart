import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/providers/localization/app_locale_provider.dart';

/// Barra de navegación inferior con 4 pestañas.
///
/// Escucha [appLocaleProvider] para reconstruirse inmediatamente cuando el
/// usuario cambia el idioma desde Ajustes, de modo que los nombres de las
/// pestañas se traducen en tiempo real.
class BottomNavWidget extends ConsumerWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Forzar reconstrucción al cambiar el idioma.
    ref.watch(appLocaleProvider);

    final l10n = AppLocalizations.of(context);

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: const Icon(Icons.folder),
          label: l10n.tabFolders,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person),
          label: l10n.tabArtists,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.queue_music),
          label: l10n.tabPlaylists,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.library_music),
          label: l10n.tabSongs,
        ),
      ],
    );
  }
}
