import 'package:flutter/material.dart';

/// Preferencia de tema que persiste el usuario.
enum AppThemePreference {
  system,
  light,
  dark,
}

extension AppThemePreferenceExt on AppThemePreference {
  ThemeMode get themeMode {
    switch (this) {
      case AppThemePreference.system:
        return ThemeMode.system;
      case AppThemePreference.light:
        return ThemeMode.light;
      case AppThemePreference.dark:
        return ThemeMode.dark;
    }
  }
}