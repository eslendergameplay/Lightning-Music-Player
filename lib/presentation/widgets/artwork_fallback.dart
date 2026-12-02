import 'package:flutter/material.dart';

/// Genera un [Color] determinista a partir de una cadena (nombre de artista).
Color colorFromString(String s, {double saturation = 0.55, double value = 0.85}) {
  if (s.isEmpty) return Colors.grey;
  int hash = 0;
  for (int i = 0; i < s.length; i++) {
    hash = s.codeUnitAt(i) + ((hash << 5) - hash);
    hash = hash & hash;
  }
  final hue = (hash.abs() % 360).toDouble();
  return HSVColor.fromAHSV(1.0, hue, saturation, value).toColor();
}

/// Obtiene la inicial mayúscula de una cadena, o '?' si está vacía.
String initialFromString(String s) {
  if (s.isEmpty) return '?';
  return s[0].toUpperCase();
}

/// Widget de fallback para artwork: muestra un círculo de color basado en el
/// artista con su inicial, en lugar de una imagen genérica.
class ArtworkFallback extends StatelessWidget {
  final String artist;
  final double size;
  final Color backgroundColor;

  const ArtworkFallback({
    super.key,
    required this.artist,
    this.size = 48.0,
    this.backgroundColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    final color = colorFromString(artist);
    final initial = initialFromString(artist);

    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 4),
      child: Container(
        width: size,
        height: size,
        color: color,
        child: Center(
          child: Text(
            initial,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: size * 0.45,
            ),
          ),
        ),
      ),
    );
  }
}
