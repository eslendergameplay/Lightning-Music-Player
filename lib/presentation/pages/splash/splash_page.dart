import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lightning_player/l10n/app_localizations.dart';

/// Pantalla de inicio con animación de carga.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToLibrary();
  }

  Future<void> _navigateToLibrary() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      context.go('/library');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final brightness = MediaQuery.of(context).platformBrightness;
    final isDark = brightness == Brightness.dark;
    final splashAsset = isDark
        ? 'assets/splash_dark.png'
        : 'assets/splash_light.png';

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              splashAsset,
              width: 200,
              height: 200,
            ),
            const SizedBox(height: 24),
            const Text(
              'Lightning Music',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.splashTagline,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
