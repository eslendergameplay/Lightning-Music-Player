import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/theme/app_theme.dart';
import 'package:lightning_player/config/theme/app_theme_preference.dart';
import 'package:lightning_player/infraestructure/services/audio_player_service.dart';
import 'package:lightning_player/infraestructure/services/permission_service.dart';
import 'package:lightning_player/presentation/providers/theme/app_theme_provider.dart';
import 'package:lightning_player/presentation/widgets/custom_app_bar.dart';

/// Ajustes de tema, preferencias y permisos.
class SettingsWidget extends StatelessWidget {
  const SettingsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: const CustomAppBar(title: 'Ajustes'),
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
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          Text(
            'Tema',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          _ThemeSwitch(),
        ],
      ),
    );
  }
}

class _ThemeSwitch extends ConsumerWidget {
  const _ThemeSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(appThemeProvider);
    final isDark = asyncValue.maybeWhen(
      data: (preference) => preference == AppThemePreference.dark,
      orElse: () => false,
    );

    return SwitchListTile(
      title: const Text('Modo oscuro'),
      subtitle: const Text('Cambiar entre tema claro y oscuro'),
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

/// Información que no se puede cambiar desde esta pantalla.
///
/// No se muestran controles que no tengan efecto (por ejemplo un interruptor
/// de notificaciones: la app no envía notificaciones).
class _PreferencesSection extends StatelessWidget {
  const _PreferencesSection();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Preferencias',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          ListTile(
            leading: Icon(Icons.language),
            title: Text('Idioma'),
            subtitle: Text('La app está disponible en español'),
          ),
        ],
      ),
    );
  }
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
    final granted = _audioGranted;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Permisos',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.audiotrack),
            title: const Text('Acceso a archivos de audio'),
            subtitle: Text(
              granted == null
                  ? 'Comprobando…'
                  : granted
                      ? 'Concedido'
                      : 'No concedido. Toca para solicitarlo.',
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
            title: const Text('Notificaciones multimedia'),
            subtitle: Text(
              _notificationGranted == null
                  ? 'Comprobando…'
                  : _notificationGranted == true
                      ? 'Concedido'
                      : 'No concedido. Toca para solicitarlo.',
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
            title: const Text('Ajustes del sistema'),
            subtitle: const Text('Cambiar permisos desde Android'),
            onTap: _openSystemSettings,
          ),
          const ListTile(
            leading: Icon(Icons.folder),
            title: Text('Seleccionar carpetas'),
            subtitle: Text('Elige las carpetas en la pestaña Carpetas'),
          ),
        ],
      ),
    );
  }
}
