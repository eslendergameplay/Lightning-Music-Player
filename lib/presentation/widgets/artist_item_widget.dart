import 'package:flutter/material.dart';
import 'package:lightning_player/l10n/app_localizations.dart';

/// Item de artista con inicial y nombre.
class ArtistItemWidget extends StatelessWidget {
  final String artist;
  final Color color;
  final VoidCallback? onTap;

  const ArtistItemWidget({
    super.key,
    required this.artist,
    this.color = Colors.blue,
    this.onTap,
  });

  /// Obtiene la primera letra del artista o '?' si está vacío.
  String get _firstLetter {
    if (artist.isEmpty) return '?';
    return artist.substring(0, 1).toUpperCase();
  }

  /// `unknown` es el valor de datos para artista vacío; se traduce al mostrarlo.
  String _displayName(AppLocalizations l10n) {
    if (artist.isEmpty || artist.toLowerCase() == 'unknown') {
      return l10n.unknownArtist;
    }
    return artist;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = Theme.of(context).brightness == Brightness.light;

    return ListTile(
      leading: CircleAvatar(
        // Fondo oscuro en ambos temas; en oscuro se mantiene el de la app.
        backgroundColor: isLight ? colorScheme.onSurface : colorScheme.surface,
        child: Text(
          _firstLetter,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        _displayName(l10n),
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }
}
