# AGENTS.md — Lightning Music

App Flutter de música local: el usuario elige carpetas de audio del teléfono, arma listas,
reproduce canciones y lee/edita los metadatos del audio (título, artista, portada, etc.).

## Ubicación y comandos

- El proyecto Flutter vive en `lightning_player/`. La raíz `lightning_music/` solo lo contiene:
  ejecuta `flutter`/`dart` desde `lightning_player/`.
- `flutter pub get`, `flutter analyze`, `flutter run` (Android es la plataforma objetivo).
- Tras cambiar providers anotados de Riverpod:
  `dart run build_runner build --delete-conflicting-outputs`
  (o `dart run build_runner watch -d` mientras desarrollas). Los `*.g.dart` se generan y se versionan;
  nunca editarlos a mano.
- `flutter analyze` debe quedar limpio. Hoy reporta 1 warning conocido:
  variable `isGoingTo` sin usar en `lib/config/router/app_router_provider.dart`.
- No existen tests (`test/` está vacío).

## Estado actual (scaffolding, no app funcional)

- `lib/main.dart` sigue siendo el template "Hello World": no envuelve en `ProviderScope`,
  no usa `MaterialApp.router` ni el router.
- `app_router_provider.dart` tiene `initialLocation: '/splash'` pero **sin rutas registradas**;
  el `redirect` está vacío.
- La mayoría de archivos de `lib/` están vacíos (contratos, impls, providers, barrel files).
  Crear la funcionalidad implica llenarlos, no solo conectarlos.
- El scaffold `client*` (datasource, repository, `client_provider`, `form/`) es plantilla
  heredada y no pertenece al dominio de música. No hay backend/API: la app es local.

## Arquitectura (mantener estas capas)

- `lib/config/`: capa transversal.
  - `domain/datasources/` y `domain/repositories/`: contratos abstractos.
  - `domain/entities/`: entidades (`general/music.dart` es la canción).
  - `router/` (go_router) y `theme/`.
- `lib/infraestructure/`: implementaciones (`*_impl.dart`), `errors/`, `inputs/` (formz).
  El nombre está mal escrito a propósito (`infraestructure`, no `infrastructure`): respetarlo.
- `lib/presentation/`: `pages/`, `views/`, `widgets/` y `providers/`
  (`audio/`, `player/`, `theme/`, `client/form/`).
- Flujo esperado: page/view → provider Riverpod → repositorio (contrato en `config/domain`)
  → datasource impl en `infraestructure`.

## Stack y convenciones

- Riverpod 3 con codegen: `@riverpod` / `@Riverpod(keepAlive: true)` + `part '*.g.dart'`.
- go_router 18, expuesto como `appRouterProvider` (keepAlive).
- Paquetes clave:
  - `assets_audio_player_plus`: reproducción (local con `Audio.file(...)`, notificaciones).
  - `audio_metadata_reader`: **lectura y escritura** de metadatos (MP3/MP4/FLAC/WAV/APE;
    OGG/Opus/AIFF solo lectura). Usar `readMetadata`/`updateMetadata`.
  - `flutter_lyric` (letras LRC), `gen_art_bg` (fondos generativos), `card_swiper`,
    `animate_do`, `popover`, `formz` (validación), `path_provider`, `uuid`.
- UI con identidad "Maze Bank" de GTA V: rojo `#C82328`, celeste `#5BC2E7`, modos claro/oscuro
  en `lib/config/theme/app_theme.dart`. Reutilizar la paleta y `AppTheme` en pantallas nuevas.
  Comentarios y textos del proyecto están en español.

## Gotchas de audio/Android

- No hay plugin para elegir carpetas ni pedir permisos (`file_picker`, `permission_handler`,
  `on_audio_query` no están en `pubspec.yaml`). Es una dependencia que hay que añadir para
  "seleccionar carpetas de audio"; no asumir que ya existe.
- `android/app/src/main/AndroidManifest.xml` no declara `READ_MEDIA_AUDIO` (Android 13+)
  ni `READ_EXTERNAL_STORAGE` (≤12). Sin esos permisos no se puede escanear audio del dispositivo.
- `assets_audio_player_plus` solo requiere `BLUETOOTH` para controles Bluetooth; no hay
  `INTERNET` declarado (no hace falta para archivos locales).
- No hay persistencia de listas/favoritos (ni sqflite, ni hive, ni shared_preferences).
- Carpetas `ios/`, `web/`, `windows/`, `linux/`, `macos/` son del template y están excluidas
  del analyzer; no tocarlas salvo pedido explícito.

## Git

- El repo git está en `C:\Users\Usuario` (el home), no en la carpeta del proyecto. Nunca uses
  `git add .`, `git commit -a` ni `git checkout .`. Stagea rutas explícitas bajo
  `Desktop/UniProyectos/atm_proyectos/lightning_music/`.
- El proyecto todavía está sin trackear (`??`).
