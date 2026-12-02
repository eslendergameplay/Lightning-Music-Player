import 'package:flutter/material.dart';

/// Barra de navegación inferior con 4 pestañas.
class BottomNavWidget extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.folder),
          label: 'Carpetas',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Artistas',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.queue_music),
          label: 'Playlists',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.library_music),
          label: 'Canciones',
        ),
      ],
    );
  }
}
