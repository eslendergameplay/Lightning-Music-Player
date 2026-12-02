# Progress Log

## Session: 2026-11-30

### Current Status
- **Phase:** 4 - Testing & Verification
- **Started:** 2026-11-30
- **Build AAB:** en ejecución en background tras el ajuste de `permission_handler`

### Actions Taken
- Movido `MainActivity.kt` a `android/app/src/main/kotlin/com/lightning/player/` y borrado el árbol `com/example`.
- Añadido MethodChannel `lightning_player/metadata` con `isWriteSupported`, `copyToCache`, `requestWriteAccess`, `writeBack` y `deleteTemp`.
- Creado `MetadataWriterService` y reescrito `AudioMetadataService.updateSongMetadata` con flujo MediaStore y limpieza en `finally`.
- Conectado `addSong`/`editMetadata` del datasource al nuevo flujo; mensajes de error genéricos.
- `audio_provider.dart`: `_hidden.clear()` en `loadSongs`; documentado “Ocultar”; mensajes sin `$e`.
- Diálogos de `songs_list_page.dart` y `artist_detail_page.dart`: “Quitar” → “Ocultar” con texto “hasta que recargues la biblioteca”.
- `settings_widget.dart`: eliminado switch de notificaciones falso y check fijo; ahora consulta el permiso real de audio.
- `AndroidManifest.xml`: label “Lightning Music”, `allowBackup=false`, `dataExtractionRules`; creado `res/xml/data_extraction_rules.xml`.
- `build.gradle.kts`: eliminada la firma release con debug key; `applicationId` confirmado sin TODO engañoso.
- `pubspec.yaml`: eliminadas dependencias sin uso directas; `just_audio` 0.10.6; `permission_handler` 12.0.3 (android 13.0.1) por compatibilidad con compileSdk 36.
- Borrado `android_plugin_patches/on_audio_query_android/android/.gradle`.
- Hive: sufijo de versión de esquema en `MusicAdapter`/`PlaylistAdapter`, compatible con objetos legacy; logs de release sin detalles.
- Providers y páginas: mensajes de error sin rutas, ids ni excepciones crudas.
- Añadido `backup_rules.xml` y `path="."` en `data_extraction_rules.xml` (requisito de Android); AAB release compilado correctamente.
- Verificado el manifiesto mergeado de release: `com.lightning.player`, `READ_MEDIA_AUDIO`, `READ_EXTERNAL_STORAGE` con `maxSdkVersion=32`, sin `MANAGE_EXTERNAL_STORAGE` y sin `INTERNET` de la app.
- Instalado el debug APK en TECNO KL4, permiso concedido por adb, app abierta sin excepciones Dart.
- Corregida la etiqueta del menú a “Ocultar de la lista” y los errores del canal nativo para que nunca muestren mensajes del sistema.

### Test Results
| Test | Expected | Actual | Status |
|------|----------|--------|--------|
| `dart run build_runner build --delete-conflicting-outputs` | regenerar providers | 16 outputs, warning informativo de opción eliminada | PASS |
| `flutter analyze` tras metadatos | sin errores | 4 issues (firma de `updateMetadata`) | FAIL (corregido) |
| `flutter analyze` final hasta ahora | sin issues | No issues found | PASS |
| `flutter build appbundle --release` con permission_handler 13 | AAB | falló por compileSdk 37 | FAIL (corregido con 12.0.3) |
| `flutter build appbundle --release` con permission_handler 12.0.3 | AAB sin firma debug | AAB de 55.5 MB generado | PASS |
| Manifiesto mergeado de release | sin permisos amplios | solo `-audio`/`-storage<=32`; sin `INTERNET` de la app | PASS |
| Instalación y arranque en TECNO KL4 | sin crashes | app abierta, sin excepciones en logcat | PASS |
| Menú de canción en el APK instalado | “Ocultar de la lista” | antes mostraba “Quitar de la lista” (corregido en código) | FIXED |

### Errors
| Error | Resolution |
|-------|------------|
| `await` en `readMetadata`/`updateMetadata` | Usar API síncrona con callback `ParserTag` |
| `unused_catch_clause` en playlist provider | `on CustomError { ... }` |
| AAR de `permission_handler_android` 14 exige compileSdk 37 | Downgrade a rama 12.x del plugin |
| Build AAB superó el timeout foreground | Continúa en background; no se relanzó |
