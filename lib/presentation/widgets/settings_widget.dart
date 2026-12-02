import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/theme/app_theme.dart';
import 'package:lightning_player/config/theme/app_theme_preference.dart';
import 'package:lightning_player/infraestructure/services/audio_player_service.dart';
import 'package:lightning_player/infraestructure/services/permission_service.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/providers/localization/app_locale_provider.dart';
import 'package:lightning_player/presentation/providers/theme/app_theme_provider.dart';
import 'package:lightning_player/presentation/widgets/custom_app_bar.dart';

/// Ajustes de tema, idioma, preferencias y permisos.
class SettingsWidget extends StatelessWidget {
  const SettingsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title: l10n.settingsTitle),
      ),
      body: ListView(
        children: const <Widget>[
          _ThemeSection(),
          Divider(),
          _PreferencesSection(),
          Divider(),
          _PermissionsSection(),
        ],
      ),
    );
  }
}

class _ThemeSection extends StatelessWidget {
  const _ThemeSection();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.settingsTheme,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const _ThemeSwitch(),
        ],
      ),
    );
  }
}

class _ThemeSwitch extends ConsumerWidget {
  const _ThemeSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final asyncValue = ref.watch(appThemeProvider);
    final isDark = asyncValue.maybeWhen(
      data: (preference) => preference == AppThemePreference.dark,
      orElse: () => false,
    );

    return SwitchListTile(
      title: Text(l10n.settingsDarkMode),
      subtitle: Text(l10n.settingsDarkModeSubtitle),
      value: isDark,
      onChanged: (bool newValue) async {
        await ref.read(appThemeProvider.notifier).setThemePreference(
          newValue ? AppThemePreference.dark : AppThemePreference.light,
        );
      },
      secondary: Icon(
        isDark ? Icons.dark_mode : Icons.light_mode,
        color: AppTheme.tealAccent,
      ),
    );
  }
}

/// Preferencias generales: por ahora el idioma de la app.
class _PreferencesSection extends ConsumerWidget {
  const _PreferencesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final localeState = ref.watch(appLocaleProvider);
    final selected = localeState.maybeWhen(
      data: (value) => value,
      orElse: () => null,
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.settingsPreferences,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.settingsLanguage),
            subtitle: Text(_languageName(l10n, selected)),
            trailing: const Icon(Icons.expand_more),
            contentPadding: EdgeInsets.zero,
            onTap: () => _showLanguageDialog(context, ref, selected),
          ),
        ],
      ),
    );
  }

  /// Nombre del idioma elegido (o "Sistema" cuando se sigue al dispositivo).
  String _languageName(AppLocalizations l10n, Locale? locale) {
    if (locale == null) return l10n.languageSystem;
    switch (locale.languageCode) {
      case 'en':
        return l10n.languageEnglish;
      case 'pt':
        return l10n.languagePortuguese;
      case 'fr':
        return l10n.languageFrench;
      case 'es':
      default:
        return l10n.languageSpanish;
    }
  }

  Future<void> _showLanguageDialog(
    BuildContext context,
    WidgetRef ref,
    Locale? selected,
  ) async {
    final l10n = AppLocalizations.of(context);
    final options = <_LanguageOption>[
      _LanguageOption(null, l10n.languageSystem, Icons.settings_suggest),
      _LanguageOption(
        const Locale('es'),
        l10n.languageSpanish,
        Icons.translate,
      ),
      _LanguageOption(
        const Locale('en'),
        l10n.languageEnglish,
        Icons.translate,
      ),
      _LanguageOption(
        const Locale('pt'),
        l10n.languagePortuguese,
        Icons.translate,
      ),
      _LanguageOption(
        const Locale('fr'),
        l10n.languageFrench,
        Icons.translate,
      ),
    ];

    final chosen = await showDialog<_LanguageOption>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.languageDialogTitle),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: <Widget>[
                for (final option in options)
                  ListTile(
                    leading: Icon(
                      option.icon,
                      color: _sameLocale(option.locale, selected)
                          ? AppTheme.tealAccent
                          : null,
                    ),
                    title: Text(
                      option.label,
                      style: TextStyle(
                        fontWeight: _sameLocale(option.locale, selected)
                            ? FontWeight.w600
                            : null,
                        color: _sameLocale(option.locale, selected)
                            ? AppTheme.tealAccent
                            : null,
                      ),
                    ),
                    trailing: _sameLocale(option.locale, selected)
                        ? const Icon(Icons.check, color: AppTheme.tealAccent)
                        : null,
                    onTap: () => Navigator.of(dialogContext).pop(option),
                  ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.cancel),
            ),
          ],
        );
      },
    );

    if (chosen == null) return;
    if (_sameLocale(chosen.locale, selected)) return;
    await ref.read(appLocaleProvider.notifier).select(chosen.locale);
  }

  bool _sameLocale(Locale? a, Locale? b) =>
      a?.languageCode == b?.languageCode;
}

class _LanguageOption {
  final Locale? locale;
  final String label;
  final IconData icon;

  const _LanguageOption(this.locale, this.label, this.icon);
}

/// Muestra el estado real del permiso de audio, nunca un check fijo.
class _PermissionsSection extends ConsumerStatefulWidget {
  const _PermissionsSection();

  @override
  ConsumerState<_PermissionsSection> createState() =>
      _PermissionsSectionState();
}

class _PermissionsSectionState extends ConsumerState<_PermissionsSection> {
  bool? _audioGranted;
  bool? _notificationGranted;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final audio = await ref
        .read(permissionServiceProvider)
        .isAudioPermissionGranted();
    final notification = await ref
        .read(permissionServiceProvider)
        .isNotificationPermissionGranted();
    if (!mounted) return;
    setState(() {
      _audioGranted = audio;
      _notificationGranted = notification;
    });
  }

  Future<void> _requestAudioPermission() async {
    await ref.read(permissionServiceProvider).ensureAudioPermission();
    await _checkPermissions();
  }

  Future<void> _requestNotificationPermission() async {
    await ref.read(permissionServiceProvider).ensureNotificationPermission();
    await _checkPermissions();
    // Reiniciar el servicio de audio para que cree la notificación ahora
    // que el permiso está concedido.
    await AudioPlayerService().init();
  }

  Future<void> _openSystemSettings() async {
    await ref.read(permissionServiceProvider).openSettings();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final granted = _audioGranted;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.settingsPermissions,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.audiotrack),
            title: Text(l10n.settingsAudioAccess),
            subtitle: Text(
              granted == null
                  ? l10n.settingsChecking
                  : granted
                      ? l10n.settingsGranted
                      : l10n.settingsNotGranted,
            ),
            trailing: granted == null
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    granted ? Icons.check_circle : Icons.warning_amber,
                    color: granted ? Colors.green : Colors.orange,
                  ),
            onTap: granted == true ? null : _requestAudioPermission,
          ),
          ListTile(
            leading: const Icon(Icons.notifications_active),
            title: Text(l10n.settingsMediaNotifications),
            subtitle: Text(
              _notificationGranted == null
                  ? l10n.settingsChecking
                  : _notificationGranted == true
                      ? l10n.settingsGranted
                      : l10n.settingsNotGranted,
            ),
            trailing: _notificationGranted == null
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    _notificationGranted == true
                        ? Icons.check_circle
                        : Icons.warning_amber,
                    color: _notificationGranted == true
                        ? Colors.green
                        : Colors.orange,
                  ),
            onTap: _notificationGranted == true
                ? null
                : _requestNotificationPermission,
          ),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: Text(l10n.settingsSystemSettings),
            subtitle: Text(l10n.settingsSystemSettingsSubtitle),
            onTap: _openSystemSettings,
          ),
          ListTile(
            leading: const Icon(Icons.folder),
            title: Text(l10n.settingsSelectFolders),
            subtitle: Text(l10n.settingsSelectFoldersSubtitle),
          ),
        ],
      ),
    );
  }
}
