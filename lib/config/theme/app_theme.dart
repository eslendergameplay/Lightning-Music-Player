import 'package:flutter/material.dart';

class AppTheme {
  final bool isDark;

  /// Color verde azulado para acciones principales.
  static const Color tealAccent = Color(0xFF00BFA6);

  /// Azul eléctrico principal de identidad Lightning.
  static const Color electricBlue = Color(0xFF38BDF8);

  const AppTheme({this.isDark = false});

  ThemeData getTheme() {
    if (isDark) {
      return ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B111E), // Azul noche profundo
        colorScheme: const ColorScheme.dark(
          primary: electricBlue, // Azul eléctrico principal (Lightning)
          onPrimary: Color(0xFF061322), // Texto oscuro legible sobre primary
          secondary: tealAccent, // Verde azulado para acciones principales
          onSecondary: Colors.white,
          tertiary: Color(0xFF16243B), // Azul pizarra para filas/cola de reproducción
          onTertiary: Color(0xFFE2E8F0),
          surface: Color(0xFF121C2D), // Tarjetas, mini player y contenedores
          onSurface: Color(0xFFF1F5F9), // Texto principal claro y nítido
          surfaceContainerHighest: Color(0xFF1D2B44), // Chips, sliders o estados activos
          outline: Color(0xFF283A58),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            color: Color(0xFFF8FAFC),
            fontWeight: FontWeight.w700,
          ),
          titleMedium: TextStyle(
            color: Color(0xFFCBD5E1),
            fontWeight: FontWeight.w500,
          ),
          bodyLarge: TextStyle(
            color: Colors.white,
          ),
          bodyMedium: TextStyle(
            color: Color(0xFFE2E8F0),
          ),
          bodySmall: TextStyle(
            color: Color(0xFF94A3B8),
          ),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Color(0xFF0F1829),
          foregroundColor: Color(0xFFF8FAFC),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        // Botón principal elevado (Play, agregar canción, etc.) en teal.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: tealAccent,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ),
        // Barra de progreso de reproducción en teal.
        sliderTheme: const SliderThemeData(
          activeTrackColor: tealAccent,
          inactiveTrackColor: Color(0xFF283A58),
          thumbColor: tealAccent,
          overlayColor: Color(0x3300BFA6),
        ),
        // Iconos de controles principales en teal.
        iconTheme: const IconThemeData(
          color: Color(0xFFF8FAFC),
          size: 24,
        ),
        // Inputs de Formz (título, artista, etc.) con borde teal cuando están activos.
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF16243B),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: Color(0xFF283A58), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: tealAccent, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: Color(0xFFEF4444), width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: Color(0xFFEF4444), width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          labelStyle: TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 14,
          ),
          hintStyle: TextStyle(
            color: Color(0xFF64748B),
            fontSize: 14,
          ),
        ),
      );
    }

    // Modo claro: Azul hielo limpio, sin fatiga visual y con alto contraste.
    return ThemeData.light().copyWith(
      scaffoldBackgroundColor: const Color(0xFFF2F6FC), // Blanco azulado muy suave
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF0284C7), // Azul cielo intenso (buen contraste en claro)
        onPrimary: Colors.white,
        secondary: tealAccent, // Verde azulado para acciones principales
        onSecondary: Colors.white,
        tertiary: Color(0xFFE0EEF9), // Azul pastel suave para filas/ítems
        onTertiary: Color(0xFF0F172A),
        surface: Colors.white, // Tarjetas, mini player y superficies limpias
        onSurface: Color(0xFF0F172A), // Texto oscuro de alto contraste
        surfaceContainerHighest: Color(0xFFD8E8F8), // Controles o selección sutil
        outline: Color(0xFFCBD5E1),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          color: Color(0xFF0F172A),
          fontWeight: FontWeight.w700,
        ),
        titleMedium: TextStyle(
          color: Color(0xFF1E293B),
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: Colors.black,
        ),
        bodyMedium: TextStyle(
          color: Color(0xFF1E293B),
        ),
        bodySmall: TextStyle(
          color: Color(0xFF475569),
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: Color(0xFF0284C7),
        foregroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
        // Botón principal elevado (Play, agregar canción, etc.) en teal.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: tealAccent,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ),
        // Barra de progreso de reproducción en teal.
        sliderTheme: const SliderThemeData(
          activeTrackColor: tealAccent,
          inactiveTrackColor: Color(0xFFCBD5E1),
          thumbColor: tealAccent,
          overlayColor: Color(0x3300BFA6),
        ),
        // Iconos de controles principales en teal.
        iconTheme: const IconThemeData(
          color: Color(0xFF0F172A),
          size: 24,
        ),
        // Inputs de Formz (título, artista, etc.) con borde teal cuando están activos.
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: Color(0xFFCBD5E1), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: tealAccent, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: Color(0xFFEF4444), width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: Color(0xFFEF4444), width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          labelStyle: TextStyle(
            color: Color(0xFF475569),
            fontSize: 14,
          ),
          hintStyle: TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 14,
          ),
        ),
    );
  }

  AppTheme copyWith({bool? isDarkMode}) =>
      AppTheme(isDark: isDarkMode ?? isDark);
}
