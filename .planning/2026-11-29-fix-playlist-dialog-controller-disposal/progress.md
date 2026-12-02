# Progress

## Session 2026-11-29
- Diagnóstico del crash `_dependents.isEmpty` al guardar una playlist.
- Archivos tocados:
  - `lib/presentation/widgets/playlist_name_dialog.dart` (controller propio del `State`).
  - `lib/presentation/widgets/song_metadata_dialog.dart` (nuevo, reutilizable).
  - `lib/presentation/widgets/widgets.dart` (export nuevo).
  - `lib/presentation/pages/songs_list/songs_list_page.dart` (usa el diálogo compartido).
  - `lib/presentation/pages/artist_detail/artist_detail_page.dart` (usa el diálogo compartido).
  - `lib/presentation/pages/playlists/playlists_page.dart` (guardas `context.mounted`).
- `flutter analyze`: **No issues found**.
- Pendiente de prueba manual en dispositivo Android.

