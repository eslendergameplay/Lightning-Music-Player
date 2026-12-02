import 'package:flutter/widgets.dart';
import 'package:lightning_player/l10n/app_localizations.dart';

AppLocalizations? _instance;

/// Traducciones accesibles sin [BuildContext] (providers y servicios).
///
/// Antes del primer frame devuelve el idioma base (español). El widget raíz
/// la actualiza cada vez que cambia el idioma de la app.
AppLocalizations get appL10n =>
    _instance ?? lookupAppLocalizations(const Locale('es'));

/// Actualiza las traducciones globales al idioma resuelto por [MaterialApp].
void updateAppL10n(Locale locale) {
  _instance = lookupAppLocalizations(locale);
}
