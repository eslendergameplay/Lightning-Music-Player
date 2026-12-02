# Plan — Singletons de servicios de audio y metadatos

**Proyecto:** `lightning_player` (Flutter, local, sin backend)
**Estado:** Pendiente de implementar (Plan mode — no se toca código todavía)

---

## Objetivo

Crear un **singleton por librería** en `lib/infraestructure/services/`, cada uno en su archivo independiente, y exportarlos todos desde el archivo de barril `services.dart`.

Librerías involucradas:
1. `assets_audio_player_plus` (reproducción)
2. `audio_metadata_reader` (lectura y escritura de metadatos)
3. `path_provider` (rutas del sistema)
4. `flutter_lyric` (letras LRC)

---

## Archivos a crear

| Archivo | Clase (singleton) | Propósito |
|---|---|---|
| `assets_audio_player_service.dart` | `AssetsAudioPlayerService` | Expone `AssetsAudioPlayer` de `assets_audio_player_plus` |
| `audio_metadata_service.dart` | `AudioMetadataService` | Expone `readMetadata` / `updateMetadata` de `audio_metadata_reader` |
| `path_provider_service.dart` | `PathProviderService` | Expone rutas (`documentos`, `almacenamiento externo`, `temp`) de `path_provider` |
| `flutter_lyric_service.dart` | `FlutterLyricService` | Expone lectura de letras LRC de `flutter_lyric` |

Cada clase sigue el patrón:

```dart
class XService {
  XService._();
  static final XService _instance = XService._();
  factory XService() => _instance;
  // ... miembros
}
```

---

## Barril `lib/infraestructure/services/services.dart`

```dart
library services;

export 'assets_audio_player_service.dart';
export 'audio_metadata_service.dart';
export 'path_provider_service.dart';
export 'flutter_lyric_service.dart';
```

Si luego se agregan providers de Riverpod para estos servicios, pueden ir en el mismo barril o en uno aparte (`service_providers.dart`).

---

## `audio_metadata_reader` — formatos y campos (para el futuro formz)

Esta información se usará cuando se definan las pantallas y los validators de Formz.

### Formatos soportados

| Operación | Formatos / extensiones |
|---|---|
| **Lectura y escritura** (`readMetadata` / `updateMetadata`) | MP3 (ID3v1, ID3v2), MP4 / M4A, FLAC, WAV, APE |
| **Solo lectura** | OGG, Opus, AIFF |

### Campos de metadatos disponibles

- `title` — título
- `artist` — artista
- `album` — álbum
- `artwork` / `picture` — portada (imagen embebida)
- `genre` — género
- `year` / `date` — año
- `trackNumber` / `track` — número de pista
- `comment`, `composer`, etc.

### Decisión de edición con Formz (esta app)

**Solo se permite editar (si el usuario lo desea):**
- `title` (título)
- `artist` (artista)

**El resto se lee (solo lectura, no editable por formz):**
- `album`, `genre`, `year`, `trackNumber`, `comment`, `composer`, `artwork` (portada)

Implicación para Formz: definir validators (`FormzInput`) solo para `title` y `artist` (p. ej. `TitleInput`, `ArtistInput` con reglas de no vacío / longitud). Los demás campos se muestran como texto plano obtenido de `audio_metadata_reader`.

---

## Prerrequisitos pendientes (antes de usar los servicios)

1. Agregar dependencia de seleccionador de carpetas (AGENTS.md lo marca como pendiente): `file_picker` y/o `permission_handler` o `on_audio_query` (no están en `pubspec.yaml`).
2. Declarar en `AndroidManifest.xml`: `READ_MEDIA_AUDIO` (Android 13+) y `READ_EXTERNAL_STORAGE` (≤12).
3. Ejecutar `flutter pub get` y `flutter analyze` (debe quedar limpio; hoy solo 1 warning conocido de `isGoingTo` en `app_router_provider.dart`).

---

## Siguiente paso

Cuando se definan las **pantallas de la app**, se crearán los validators de Formz para `title` y `artist` y se conectarán estos servicios con los providers de Riverpod (`@Riverpod(keepAlive: true)`).
