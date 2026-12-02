import 'package:flutter/material.dart';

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

  /// Obtiene el nombre mostrado: 'unknown' si está vacío.
  String get _displayName {
    if (artist.isEmpty || artist.toLowerCase() == 'unknown') return 'unknown';
    return artist;
  }

  @override
  Widget build(BuildContext context) {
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
        _displayName,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }
}
