# Task Plan: Reproducción en segundo plano y playlists en el reproductor

## Goal
Reproducir música en segundo plano con notificación multimedia (carátula, play/pausa, X) y hacer que el reproductor maneje colas de playlist con bucle/secuencia, deep link desde la notificación y navegación hacia atrás consistente.

## Next Step
Entregar al usuario: resumen de cambios y pasos para probar en TECNO KL4.

## Current Phase
Phase 6

## Phases

### Phase 1: Requirements & Discovery
- [x] Confirmar UX con el usuario (ícono repetir, X, navegación)
- [x] Revisar arquitectura actual y documentar hallazgos
- [x] Consultar documentación de audio_service 0.18.19
- **Status:** complete

### Phase 2: Dependencias y configuración Android
- [x] Añadir audio_service y resolver dependencias
- [x] Permisos, servicio, receiver e ícono X en AndroidManifest
- [x] MainActivity extiende AudioServiceActivity y expone origen del arranque
- **Status:** complete

### Phase 3: Handler de audio y estado del reproductor
- [x] Implementar LightningAudioHandler con cola, repetir, arte en caché y stop limpio
- [x] Inicializar AudioService y permiso de notificaciones en main/permission_service
- [x] Extender PlayerState/PlayerNotifier con cola, índice y modo de repetición
- [x] Regenerar *.g.dart
- **Status:** complete

### Phase 4: UI y navegación
- [x] openPlayer con contexto de playlist y botón "Reproducir todo"
- [x] Reproductor con iconos de repetición/cola y panel de canciones
- [x] Deep link desde notificación y pestaña Artistas al reanudar con sesión viva
- **Status:** complete

### Phase 5: Verificación
- [x] flutter analyze limpio (No issues found!)
- [x] Compilar APK debug (build/app/outputs/flutter-apk/app-debug.apk)
- [x] Compilar AAB release (build/app/outputs/bundle/release/app-release.aab, 56.4 MB)
- [x] Instalar y probar en TECNO KL4 (BottomNavigationBar: Equalizer y Playlist dialogs)
- [x] Probar en dispositivo TECNO KL4 (notificación, X, deep link, playlists)
- **Status:** complete

### Phase 6: BottomNavigationBar interna del reproductor
- [x] Añadir equalizerProfile a PlayerState
- [x] Añadir setEqualizerProfile a PlayerNotifier
- [x] Implementar BottomNavigationBar con 2 pestañas (Equalizer, Playlist) en player_page.dart
- [x] Dialogo Equalizer con perfiles: Normal, Bass Boost, Vocal, Treble Boost, Flat
- [x] Bottom sheet desplegable para playlist (showModalBottomSheet desde abajo) en lugar de AlertDialog
- [x] Botón playlist junto a Play/Pausa abre el bottom sheet (no Navigator.pop)
- [x] flutter analyze limpio
- [x] Compilar e instalar APK debug en TECNO KL4
- **Status:** complete

### Phase 7: Corrección de permiso de notificaciones
- [x] AudioPlayerService.init() ahora es reintentable (se eliminó if (_initialized) return)
- [x] main.dart pide ensureNotificationPermission() antes de AudioPlayerService().init()
- [x] settings_widget.dart reinicia AudioPlayerService().init() tras conceder el permiso
- [x] flutter analyze limpio
- [x] Compilar e instalar APK debug en TECNO KL4
- **Status:** complete

### Phase 8: Quitar botón "Reproducir toda la playlist"
- [x] Eliminar _buildPlayAll y su IconButton de playlist_detail_page.dart
- [x] flutter analyze limpio
- [x] Compilar e instalar APK debug en TECNO KL4
- **Status:** complete

### Phase 9: Verificación final en dispositivo
- [x] Probar en TECNO KL4: notificación aparece tras conceder permiso
- [x] Probar en TECNO KL4: bottom sheet desde abajo para playlist
- [x] Probar en TECNO KL4: botón playlist junto a play abre sheet
- [x] Probar en TECNO KL4: playlist_detail sin botón "Reproducir todo"
- [x] Probar en TECNO KL4: clic en canción de playlist_detail activa la playlist automáticamente
- **Status:** complete

### Phase 10: flutter_local_notifications como singleton
- [x] Añadir flutter_local_notifications: ^18.0.1 a pubspec.yaml
- [x] Crear LocalNotificationService como singleton en infraestructure/services/
- [x] Exportar LocalNotificationService en services.dart (barrel file)
- [x] Configurar coreLibraryDesugaring en android/app/build.gradle.kts
- [x] flutter analyze limpio
- [x] Compilar e instalar APK debug en TECNO KL4
- **Status:** complete

### Phase 11: Activación automática de playlist desde playlist_detail
- [x] openPlayer recibe queue, playlistId, playlistName, initialIndex al hacer clic en canción de playlist_detail_page.dart
- [x] flutter analyze limpio
- [x] Compilar e instalar APK debug en TECNO KL4
- **Status:** complete

### Phase 12: Entrega
- [x] Resumir cambios y recordar keystore/email/URL de privacidad
- **Status:** complete

### Phase 13: Diagnóstico de notificación ausente (audio_service)
- [x] Migrar a `just_audio_background` y revertir a `audio_service` + `just_audio` (decisión del usuario)
- [x] `AudioPlayerService.init()` ya no reemplaza el handler si falla y solo registra una vez
- [x] Quitar `androidStopForegroundOnPause: false` (incompatible con `androidNotificationOngoing: true` por aserción de audio_service)
- [x] Confirmar en logcat que `AudioService.init` ya no falla
- [x] flutter analyze limpio y APK debug instalado
- [x] Confirmar en dispositivo: notificación visible, play/pausa, X quita la notificación
- **Status:** complete

### Phase 14: Estabilidad del reproductor
- [x] Corregir `clamp(0, -1)` en `PlayerNotifier._subscribeToPlayer` con cola vacía
- [x] `LightningAudioHandler.stop()` bloquea emisiones tardías (`_isStopped`) y cancela la notificación
- [x] Verificar en dispositivo sin excepciones en logcat
- **Status:** complete

### Phase 15: Notificación tras cerrar con X y volver a reproducir
- [x] Evitar `AudioProcessingState.idle` en `stop()` (audio_service destruye el servicio y no puede re-notificar)
- [x] `stop()` deja el servicio en pausa, conserva fuentes/cola y cancela la notificación desde el canal nativo
- [x] `play()` reactiva `_isStopped` para volver a publicar estado y recrear la notificación
- [x] Verificado en TECNO KL4: X → 0 notificaciones; play → notificación de vuelta; reabrir canción → notificación de vuelta
- **Status:** complete

## Errores/pendientes conocidos
- (ninguno pendiente; Hive se corrigió eliminando el byte de versión de esquema que rompía la lectura de objetos anidados en playlist)

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| `audio_service` con handler propio, no `just_audio_background` | Permite ícono X propio y deep link controlado |
| Ciclo repetir: `repeat_one` ↔ `repeat` | El usuario pidió solo dos estados, sin "apagado" |
| X = stop + limpiar cola + quitar notificación | Respuesta explícita del usuario |
| Notificación → Player; launcher con sesión viva → pestaña Artistas | Navegación acordada; no saltar de pestaña al volver de background |
| Paquete `com.lightning.player` sin cambios | Identidad ya confirmada para Play Store |
| `infraestructure` con doble r, como existe en el proyecto | Convención del repositorio |
| BottomNavigationBar interna (no la de la app) | Mantiene el reproductor visible y accesible desde la misma pantalla |
| AlertDialog para Equalizer y Playlist | Consistencia con los diálogos existentes de la app |
| showModalBottomSheet para playlist (no AlertDialog) | Usuario pidió desplegable desde abajo hacia arriba sobre el bottom nav |
| AudioPlayerService.init() reintentable | Permite reiniciar el servicio tras conceder el permiso de notificaciones |
| Pedir permiso de notificación antes de init en main() | La notificación puede crearse desde el primer inicio si el permiso está concedido |
| Reiniciar AudioPlayerService desde settings tras conceder permiso | Si el usuario concede el permiso después, la notificación se crea al volver |
| Quitar botón "Reproducir toda la playlist" de playlist_detail | Al clickear una canción ya se reproduce la playlist desde esa canción |
| Estructura de ListTile basada en playlists_page.dart | El usuario pidió basarse específicamente en ese archivo |
| flutter_local_notifications como singleton en infraestructure/services/ | Usuario pidió usar este paquete para la notificación multimedia |
| coreLibraryDesugaring habilitado en build.gradle.kts | flutter_local_notifications 18.0.1 lo requiere en AGP 9.0 |
| openPlayer con contexto de playlist desde playlist_detail | Al clic en canción de playlist_detail, se activa la playlist automáticamente con todas sus canciones |

## Errors Encountered
| Error | Resolution |
|-------|------------|
| `queryParameters` no existe en GoRouterState | Usar `state.uri.queryParameters` |
| `playlist_off` no existe en Icons | Cambiar a `queue_music` / `playlist` |
| Duplicate definition `player` getter | Remover duplicado en audio_player_service.dart |
| Unused/duplicate imports | Limpiar imports en player_provider y player_page |
| `queueIndex` no existe en PlayerState | Usar `_player.currentIndex` |
| ConsumerStatefulWidget.build no recibe WidgetRef | Cambiar firma a `Widget build(BuildContext context)` y usar `ref` directamente |
| copyWith no existe en PlayerNotifier | Añadir método `setEqualizerProfile` al notificador |
| Clases helper anidadas en _PlayerPageState | Añadir llave de cierre correcta del estado antes de las clases |
| _PlaylistPanel sin usar tras eliminar _mostrarCancionesPlaylist | Eliminar clase _PlaylistPanel completa |
| AudioPlayerService.init() no reintentable | Eliminar verificación if (_initialized) return para permitir reinicio |
| Notificación no aparece tras conceder permiso | Pedir permiso antes de init en main() y reiniciar desde settings |
| flutter_local_notifications requiere core library desugaring | Añadir isCoreLibraryDesugaringEnabled y coreLibraryDesugaring dependency en build.gradle.kts |
| Clic en canción de playlist_detail no activa playlist | Pasar queue, playlistId, playlistName, initialIndex al openPlayer |
| `AudioService.init` fallaba silenciosamente y no había notificación | Aserción: `androidNotificationOngoing: true` exige `androidStopForegroundOnPause` en `true`; se quitó el `false` |
| Repetir `AudioService.init` (settings) rompía el handler registrado | `init()` ahora solo registra una vez (`_registered`) y reutiliza el handler |
| Hive: `CustomError` en `_readSchemaVersion` | Corregido: se eliminó el byte de sufijo de versión de esquema que rompía la lectura de objetos anidados (los `Music` dentro de una `Playlist` comparten el mismo `BinaryReader`, así que un byte extra se interpretaba como tipo del siguiente elemento). Se eliminó `_readSchemaVersion`, `_legacySchemaVersion` y `_currentSchemaVersion` de ambos adaptadores. |
| Tras la X, la notificación no volvía a aparecer al reproducir de nuevo | `stop()` emitía `idle` y audio_service destruía el servicio; ahora pausa, conserva la cola y cancela la notificación nativa |
