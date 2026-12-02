import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/router/app_router_provider.dart';
import 'package:lightning_player/presentation/widgets/widgets.dart';

/// Términos y Condiciones de la app.
class TermsWidget extends ConsumerWidget {
  const TermsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: const CustomAppBar(title: 'Términos y Condiciones'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Términos y Condiciones',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const Text(
              '1. Aceptación de los términos\n\n'
              'Al usar Lightning Music, aceptas estos términos y condiciones. '
              'Si no estás de acuerdo, no uses la aplicación.\n\n'
              '2. Uso de la aplicación\n\n'
              'Lightning Music es una aplicación local para reproducir archivos '
              'de audio almacenados en tu dispositivo. No subimos ni compartimos '
              'tus archivos con terceros.\n\n'
              '3. Archivos de audio\n\n'
              'Tú eres responsable de los archivos de audio que agregues a la '
              'aplicación. Asegúrate de tener los derechos necesarios para '
              'reproducirlos.\n\n'
              '4. Metadatos\n\n'
              'Puedes editar el título y el artista de las canciones. El resto '
              'de los metadatos (álbum, género, año, portada) se leen como '
              'solo lectura.\n\n'
              '5. Permisos\n\n'
              'La aplicación solicita permisos para acceder a los archivos de '
              'audio de tu dispositivo. Puedes revocarlos en cualquier momento '
              'desde la configuración de tu dispositivo.\n\n'
              '6. Descargo de responsabilidad\n\n'
              'La aplicación se proporciona "tal cual" sin garantías de ningún '
              'tipo. No nos hacemos responsables por daños o pérdidas derivados '
              'del uso de la aplicación.\n\n'
              '7. Cambios a los términos\n\n'
              'Podemos actualizar estos términos en cualquier momento. Te '
              'notificaremos de cualquier cambio significativo.\n\n'
              '8. Contacto\n\n'
              'Si tienes preguntas sobre estos términos, contáctanos.',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  final router = ref.read(appRouterProvider);
                  if (router.canPop()) router.pop();
                },
                child: const Text('Entendido'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
