# Findings: Reproducción en segundo plano y playlists

- `audio_service` 0.18.19 (Context7 `/ryanheise/audio_service`, High, 701 snippets) permite `AudioService.init` con `BaseAudioHandler + QueueHandler + SeekHandler`, `PlaybackState.controls` y `androidCompactActionIndices`.
- `MediaControl` acepta un `androidIcon` propio con `action: MediaAction.stop`: se usa un vector X en `drawable/ic_notification_close.xml` mientras el handler ejecuta `stop()`.
- El click de notificación usa la acción nativa `com.ryanheise.audioservice.NOTIFICATION_CLICK`; el plugin lo transforma en `AudioService.notificationClicked`. En frío se puede leer el action del intent desde `MainActivity` para decidir la navegación.
- `artUri` con esquema `file` se envía directo al nativo; por eso el artwork base64 se escribe a caché. `preloadArtwork: true` evita imagén vacía.
- Android: `WAKE_LOCK`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK` (targetSdk 36), `POST_NOTIFICATIONS` (API 33+); servicio `com.ryanheise.audioservice.AudioService` con `foregroundServiceType="mediaPlayback"` y receiver `MediaButtonReceiver`.
- `MainActivity` debe extender `AudioServiceActivity` y conservar el `MethodChannel lightning_player/metadata`.
- Estado previo: `AudioPlayerService` singleton con `AudioPlayer` único, `play()` hacía `await player.play()` (el Future termina al pausar/finalizar) y `loadSong` forzaba `LoopMode.one`.
- `openPlayer` cargaba una sola canción y hacía `push('/player')`, sin contexto de playlist.
- `LibraryPage` mantiene `_selectedIndex` local y `IndexedStack`; `/library` no acepta parámetros.
- AGP 9.1.0 / Kotlin 2.4.0 / compileSdk 36 / targetSdk 36 / minSdk flutter.minSdkVersion; `permission_handler` 12.0.3.
- Proyecto con `.pwf-enabled`: se creó plan propio `2026-11-30-reproduccion-segundo-plano-y-playlists`.
