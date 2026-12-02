import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/helpers/app_l10n.dart';
import 'package:lightning_player/config/config.dart';
import 'package:lightning_player/infraestructure/services/services.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/providers/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Si Hive falla, la app sigue funcionando con playlists en memoria.
  try {
    await HiveService().init();
  } catch (_) {
    // Sin detalles en release: la app sigue funcionando solo en memoria.
    if (kDebugMode) debugPrint('No se pudo inicializar Hive.');
  }

  // El origen del arranque se lee antes de iniciar Flutter/Dart por completo.
  await LaunchService().init();

  // Pedir el permiso de notificaciones antes de iniciar el servicio de audio
  // para que la notificación multimedia se pueda crear correctamente.
  try {
    await PermissionService().ensureNotificationPermission();
  } catch (_) {
    if (kDebugMode) debugPrint('No se pudo solicitar el permiso de notificaciones.');
  }

  // Inicializar el servicio de audio con audio_service (dentro de try/catch).
  try {
    await AudioPlayerService().init();
  } catch (_) {
    if (kDebugMode) debugPrint('No se pudo inicializar el servicio de audio.');
  }

  runApp(const ProviderScope(child: LightningApp()));
}

class LightningApp extends ConsumerStatefulWidget {
  const LightningApp({super.key});

  @override
  ConsumerState<LightningApp> createState() => _LightningAppState();
}

class _LightningAppState extends ConsumerState<LightningApp>
    with WidgetsBindingObserver {
  StreamSubscription<bool>? _notificationClickSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _notificationClickSubscription =
        AudioService.notificationClicked.listen(_onNotificationClicked);
  }

  @override
  void dispose() {
    _notificationClickSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// La notificación abre el reproductor encima de la pantalla actual.
  void _onNotificationClicked(bool clicked) {
    if (!clicked || !mounted) return;
    final router = ref.read(appRouterProvider);
    final path = router.state.uri.path;
    if (path == '/player' || path == '/splash') return;
    router.push('/player');
  }

  /// Al volver del fondo con música sonando, muestra Artistas si estaba en la pestaña por defecto.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !mounted) return;
    if (!AudioPlayerService().handler.hasQueue) return;
    if (ref.read(libraryTabProvider) != 0) return;
    ref.read(libraryTabProvider.notifier).select(1);
  }

  @override
  Widget build(BuildContext context) {
    final themeState = ref.watch(appThemeProvider);
    final goRouter = ref.watch(appRouterProvider);
    final localeState = ref.watch(appLocaleProvider);
    final locale = localeState.maybeWhen(
      data: (value) => value,
      orElse: () => null,
    );
    final themeMode = themeState.when(
      data: (pref) => pref.themeMode,
      loading: () => ThemeMode.system,
      error: (_, _) => ThemeMode.system,
    );
    return MaterialApp.router(
      routerConfig: goRouter,
      theme: AppTheme(isDark: false).getTheme(),
      darkTheme: AppTheme(isDark: true).getTheme(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) {
        // Mantiene sincronizadas las traducciones sin BuildContext y permite
        // que el cambio de idioma se aplique en tiempo real.
        updateAppL10n(Localizations.localeOf(context));
        return child ?? const SizedBox.shrink();
      },
      debugShowCheckedModeBanner: false,
      title: 'Lightning-App',
    );
  }
}
