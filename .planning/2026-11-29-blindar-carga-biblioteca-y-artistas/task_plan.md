# Task Plan: Blindar carga de biblioteca y página de artistas

## Goal
Que la página de Artistas (y Canciones) nunca se quede "cargando" para siempre: timeout en el escaneo, estado de error con botón Reintentar, y lectura de metadatos en isolate para no bloquear la UI.

## Next Step
Probar en el dispositivo TECNO (113 canciones): carga inicial, tiempo de carga, y comportamiento ante fallo.

## Current Phase
Phase 4

## Phases

### Phase 1: Diagnóstico
- [x] Confirmar que Artistas y Canciones comparten audioProvider
- [x] Detectar que loadSongs no tiene timeout ni finally (puede quedar isLoading=true para siempre)
- [x] Detectar lectura de metadatos secuencial en hilo principal (bloquea UI)
- [x] Detectar reescaneo completo al editar/borrar canción
- **Status:** complete

### Phase 2: Blindaje de loadSongs (audio_provider.dart)
- [x] Timeout de 25s con TimeoutException
- [x] Token de carga para descartar resultados antiguos
- [x] finally que siempre apaga isLoading
- [x] Mensajes de error guardados en audioState.message
- **Status:** complete

### Phase 3: Actualizaciones puntuales (no reescanear todo)
- [x] addSong: añadir a state.songs sin recargar
- [x] editSongMetadata: actualizar canción en state.songs sin recargar
- [x] deleteSong: quitar de state.songs sin recargar
- [x] getSongDetail/getSongsByArtist: consultar state.songs primero
- **Status:** complete

### Phase 4: Rendimiento del escaneo inicial (audio_mapper + datasource)
- [x] fileToMusicList lee metadatos en Isolate.run (no bloquea UI)
- [x] readMetadata directo del paquete (sin servicio intermedio innecesario)
- [x] _findSongModelById consulta MediaStore rápido para getSongById/deleteSong/editMetadata
- [x] Duración convertida int?(ms) → Duration
- **Status:** complete

### Phase 5: UI con estado de error y reintento
- [x] artists_page.dart: error + botón Reintentar
- [x] songs_list_page.dart: error + botón Reintentar
- [x] library_page.dart: _initialLoad con try/catch
- **Status:** complete

### Phase 6: Verificación
- [x] flutter analyze: No issues found
- [ ] Prueba en dispositivo Android (carga inicial, reintento, editar/borrar)
- **Status:** in_progress

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| Timeout 25s en loadSongs | Suficiente para 113 canciones con metadatos en isolate; evita cuelgue infinito |
| Metadatos en Isolate.run | readMetadata es síncrono y bloquea el hilo de UI; en isolate no congela la app |
| Portada vacía en carga inicial | audio_metadata_reader 1.8.1 usa getImage: false por defecto; se ajusta después si se quiere portada |
| Error solo se muestra si songs.isEmpty | Si ya había canciones cargadas, se mantienen visibles aunque el recarga falle |

## Errors Encountered
| Error | Resolution |
|-------|------------|
| SongModel.artist/album son String? | Usar ?? '' al mapear a Music |
| SongModel.duration es int? (ms) | Convertir con Duration(milliseconds:) |
