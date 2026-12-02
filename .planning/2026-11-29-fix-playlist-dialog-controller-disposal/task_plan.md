# Task Plan: Corregir crash `_dependents.isEmpty` al guardar una playlist

## Goal
Eliminar el error `'_dependents.isEmpty': is not true` que aparece al guardar una playlist, haciendo que cada `TextEditingController` de un diálogo viva mientras viva su `TextField` (desecho en `State.dispose`, no tras `showDialog`).

## Next Step
Prueba manual en Android: crear playlist desde el estado vacío y desde la hoja "Agregar a una playlist".

## Current Phase
Phase 4

## Phases

### Phase 1: Diagnóstico
- [x] Reproducir mentalmente el flujo desde `playlists_page.dart`
- [x] Localizar el `dispose()` prematuro del controller
- [x] Confirmar el patrón conocido (controller desechado + overlay → `_dependents.isEmpty`)
- **Status:** complete

### Phase 2: Diálogo de nombre de playlist
- [x] Convertir `showPlaylistNameDialog` en un `StatefulWidget` que posee el controller
- [x] Desechar el controller en `State.dispose`
- **Status:** complete

### Phase 3: Diálogos de metadatos de canción
- [x] Crear `song_metadata_dialog.dart` reutilizable con controllers propios
- [x] Usarlo en `songs_list_page.dart` y `artist_detail_page.dart`
- [x] Exportarlo en `widgets.dart`
- **Status:** complete

### Phase 4: Guardas y verificación
- [x] Añadir `context.mounted` tras los `await` en `playlists_page.dart`
- [x] `flutter analyze` sin nuevos avisos
- [ ] Prueba manual en Android (crear desde vacío, desde la hoja, renombrar, editar metadatos)
- **Status:** in_progress

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| El controller se crea y se libera en el `State` del diálogo | `showDialog` completa el future en el `pop`, antes de la animación de salida; el `TextField` sigue montado y puede reconstruirse con un controller ya liberado |
| Un solo widget reutilizable para metadatos | Los dos `_editSongDialog` eran idénticos; centralizar evita repetir el bug |
| Mantener el comportamiento de nombre vacío → `null` | No cambiar la UX actual |

## Errors Encountered
| Error | Resolution |
|-------|------------|
