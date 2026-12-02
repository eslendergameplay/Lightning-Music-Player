# Findings

## Causa del error
- `showDialog` devuelve su future en `pop`, no cuando la ruta termina de salir (~200-300 ms).
- `playlist_name_dialog.dart` liberaba el `TextEditingController` justo después del `await`.
- Al guardar, el provider de playlists cambia de estado (vacío → lista) y el teclado se cierra:
  `MediaQuery` notifica a sus dependientes y el `TextField` del diálogo, todavía montado, se
  reconstruye con un controller liberado.
- La excepción a mitad de build deja un `InheritedElement` (foco/overlay) con dependientes vivos
  y al desactivarse dispara el assert `_dependents.isEmpty` en `framework.dart:6281`
  (Flutter 3.47, `C:\flutter`).
- Por eso el widget reportado es `MaterialApp` en `main.dart`: la notificación nace en
  `MediaQuery`.

## Otros puntos con el mismo patrón
- `lib/presentation/pages/songs_list/songs_list_page.dart` (`_editSongDialog`).
- `lib/presentation/pages/artist_detail/artist_detail_page.dart` (`_editSongDialog`).

## Referencias consultadas
- SDK local: `C:\flutter\packages\flutter\lib\src\widgets\framework.dart` (líneas 2135-2148, 4645, 4810-4843, 6280-6283).
- GitHub: caso equivalente en otro repo Flutter (`TextEditingController` liberado en la animación
  de salida del diálogo ⇒ error de overlay `_dependents.isEmpty`).
