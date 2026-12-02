# Findings & Decisions

## Requirements
- Persistir playlists al reiniciar la app.
- Guardar únicamente nombre y lista de canciones (lo que usa el item de la lista).
- Usar Hive.
- Crear contratos en `config/domain/datasources` y `config/domain/repositories`.
- Implementar en `infraestructure/datasources` y `infraestructure/repositories`.
- Servicio Hive en `infraestructure/services` y barrels correspondientes.
- Conectar en `audio_provider.dart` y usar en `playlists_page.dart`.
- Validaciones y bloques try/catch/finally porque Hive puede fallar.

## Research Findings
- Contratos existentes: `AudioDatasource`, `AudioRepository` con métodos async y mismos nombres en impl.
- `Playlist` tiene `id`, `name`, `List<Music> songs` y `copyWith`.
- `Music` y entidades se exportan desde `config/domain/entities/entities.dart`.
- Barrels: `config/domain/datasources/datasources.dart`, `config/domain/repositories/repositories.dart`, `infraestructure/datasources/datasources.dart`, `infraestructure/repositories/repositories.dart`, `infraestructure/services/services.dart`.
- `PlaylistNotifier` en `presentation/providers/playlists/playlist_provider.dart` es en memoria: `create`, `rename`, `remove`, `addSong`, `removeSong`, `byId`.
- `playlists_page.dart` consume `playlistProvider` (List<Playlist>) y llama al notifier.
- Errores: `CustomError`, `UnexpectedError` y `handleError(ErrorCase.*)`.

## Technical Decisions
| Decision | Rationale |
|----------|-----------|
| Hive con adapters manuales | Evita codegen extra y mantiene el control de serialización |
| Persistir nombre + canciones | Solo lo que necesita el item de la lista |
| Servicio en infraestructure/services | Inicialización centralizada de Hive y registro de adapters |

## Issues Encountered
| Issue | Resolution |
|-------|------------|
| Rutas con doble `atm_proyectos` en exploratory reads | Se corrigieron a la ruta real del proyecto |
| `flutter analyze` reportó `imageSize` sin usar en drawer_widget.dart (cambio del usuario) | Se quitó la variable local sin uso para dejar analyze limpio |
| `--delete-conflicting-outputs` ya no es opción de build_runner | Se ejecutó `dart run build_runner build` (el warning es informativo) |

## Resources
- Context7 `/isar/hive` v2.2.3: TypeAdapter manual (BinaryReader/BinaryWriter) y operaciones de box.
- `hive_flutter` 1.1.0: `Hive.initFlutter()`.
- `lib/presentation/providers/audio/audio_provider.dart`
- `lib/presentation/pages/playlists/playlists_page.dart`
