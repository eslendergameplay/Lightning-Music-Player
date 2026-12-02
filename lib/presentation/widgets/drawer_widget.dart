import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/router/app_router_provider.dart';
import 'package:lightning_player/l10n/app_localizations.dart';

/// Menú lateral con Ajustes y Términos y Condiciones.
class DrawerWidget extends ConsumerWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final logoAsset = 'assets/logo_drawer.png';
    final size = MediaQuery.of(context).size;

    return Drawer(
      child: Column(
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(logoAsset),
                fit: BoxFit.cover,
              ),
            ),
            child: SafeArea(child: SizedBox(width: size.width * 0.60, height: size.height * 0.16))
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: Text(l10n.settingsTitle),
            onTap: () {
              Navigator.of(context).pop();
              ref.read(appRouterProvider).push('/settings');
            },
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: Text(l10n.termsTitle),
            onTap: () {
              Navigator.of(context).pop();
              ref.read(appRouterProvider).push('/terms');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: Text(l10n.exit),
            onTap: () {
              Navigator.of(context).pop();
              SystemNavigator.pop();
            },
          ),
        ],
      ),
    );
  }
}
