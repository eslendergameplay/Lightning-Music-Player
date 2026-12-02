# Findings & Decisions

## Requirements
- Persistir playlists con Hive y verificar que sobrevivan al reinicio (ya verificado en TECNO KL4).
- Auditar la app para Google Play y aplicar correcciones sin romper reproductor, imágenes ni logo del drawer.
- Mantener `applicationId = "com.lightning.player"`.
- Conservar la edición de metadatos sin `MANAGE_EXTERNAL_STORAGE`.
- “Quitar canción” = ocultar hasta recargar, sin borrar el archivo.
- Keystore, email de contacto y URL de privacidad quedan en espera del usuario.

## Research Findings
- `audio_metadata_reader` 1.8.1: `readMetadata(File)` es síncrono; `updateMetadata(File, void Function(ParserTag))` también es síncrono y conserva los tags no tocados. Se usa `metadata.setTitle(...)` / `setArtist(...)`.
- `MediaStore.createWriteRequest` (API 30+) permite pedir al usuario autorización para modificar un archivo concreto sin permiso amplio de almacenamiento.
- `permission_handler` 13.x arrastra `permission_handler_android` 14.x, que exige compileSdk 37; el proyecto usa AGP 9.1.0 con compileSdk 36. `permission_handler` 12.0.3 resuelve `permission_handler_android` 13.0.1 (compileSdk 35) y mantiene la API usada.
- `just_audio` 0.10.6 conserva `AudioPlayer`, `setFilePath`, `play/pause/stop`, `seek`, `setVolume` y `setLoopMode`.
- Hive `BinaryReader` expone `availableBytes`; permite añadir un byte de versión al final de cada objeto y seguir leyendo los objetos legacy sin ese byte.
- `material_ui` sigue apareciendo como dependencia transitiva después de quitarla del `pubspec.yaml`; no se importa en `lib/`.

## Technical Decisions
| Decision | Rationale |
|----------|-----------|
| Mantener `com.lightning.player` | Confirmado por el usuario; se corrigió solo la ruta de `MainActivity.kt` |
| `MediaStore.createWriteRequest` + MethodChannel | Cumple Play sin `MANAGE_EXTERNAL_STORAGE`; confirmación por archivo |
| Android < 11 sin edición | No existe `createWriteRequest`; se muestra mensaje claro |
| “Ocultar” se limpia en `loadSongs` | El usuario pidió que dure “hasta recargar” |
| Ajustes sin switches falsos | La app no envía notificaciones; se muestra el permiso real |
| `allowBackup=false` + `dataExtractionRules` | Playlists y preferencias quedan solo en el dispositivo |
| Release sin firma debug | Quitar `signingConfigs.debug` evita subir una clave insegura; firma pendiente del keystore |
| `permission_handler: ^12.0.3` | Última rama compatible con compileSdk 36/AGP 9.1 sin subir el SDK |
| Versión de esquema Hive como sufijo | Migración retrocompatible con la caja ya creada en el dispositivo |
| Mensajes genéricos en UI/logs | No exponer rutas, ids ni `e.toString()` al usuario en release |
| `backup_rules.xml` con `path="."` | `allowBackup=false` más reglas válidas para Android 11 y menores; el AAB vuelve a compilar |
| Errores del MethodChannel mapeados por código | El mensaje nativo puede contener detalles del sistema; Dart muestra texto fijo según `e.code` |
| Etiqueta del menú cambiada a “Ocultar de la lista” | El diálogo ya decía “Ocultar”, pero el item del menú seguía diciendo “Quitar” |

## Issues Encountered
| Issue | Resolution |
|-------|------------|
| `updateMetadata` llamado con `AudioMetadata` | Cambiado al callback `void Function(ParserTag)` de audio_metadata_reader 1.8.1 |
| `flutter analyze` con 3 `unused_catch_clause` | `on CustomError { ... }` en `playlist_provider.dart` |
| Build AAB falló: permission_handler_android 14 exige compileSdk 37 | Downgrade a `permission_handler 12.0.3` / android 13.0.1 |
| Build AAB en background | En espera del resultado automático; no se lanzó una segunda copia |

## Resources
- https://pub.dev/packages/audio_metadata_reader
- https://pub.dev/packages/just_audio
- https://pub.dev/packages/permission_handler
- https://developer.android.com/reference/android/provider/MediaStore#createWriteRequest(android.content.ContentResolver,%20java.util.Collection%3Candroid.net.Uri%3E)
