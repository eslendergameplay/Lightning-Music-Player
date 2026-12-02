# Task Plan: Auditoría Play Store y metadatos

## Goal
Dejar la app lista para Play Store en todo lo que no depende de datos del usuario: firma pendiente, identidad coherente, metadatos editables vía MediaStore, ocultar canciones sin engañar, Ajustes honestos, sin backup automático y dependencias limpias.

## Next Step
Esperar el resultado del `flutter build appbundle --release` en background; después verificar en TECNO KL4 la edición de metadatos y “Ocultar”/recargar.

## Current Phase
Phase 4

## Phases

### Phase 1: Requirements & Discovery
- [x] Auditar código, manifiesto, Gradle y dependencias
- [x] Confirmar `applicationId` actual (`com.lightning.player`) sin cambios
- [x] Confirmar que la edición de metadatos se conserva
- [x] Confirmar "Quitar canción" = ocultar hasta recargar
- **Status:** complete

### Phase 2: Planning & Structure
- [x] Diseñar MethodChannel nativo + flujo MediaStore `createWriteRequest`
- [x] Definir fases y pendientes (keystore, email, URL de privacidad)
- **Status:** complete

### Phase 3: Implementation
- [x] Mover `MainActivity.kt` a la carpeta del package real y añadir canal nativo
- [x] Implementar `MetadataWriterService` y flujo de escritura en `AudioMetadataService`/datasource
- [x] Ocultar canción hasta recargar (`_hidden` se limpia) y renombrar a "Ocultar"
- [x] Quitar controles falsos de Ajustes y mostrar estado real de permisos
- [x] Desactivar backup automático (`allowBackup`, dataExtractionRules)
- [x] Limpiar dependencias sin uso, logs con rutas y versión de esquema Hive
- **Status:** complete

### Phase 4: Testing & Verification
- [x] `flutter analyze`
- [ ] `flutter build appbundle --release` (en background)
- [ ] Verificar en TECNO KL4 (edición de metadatos y ocultar/recargar)
- **Status:** in_progress

### Phase 5: Delivery
- [ ] Entregar resumen y recordar los 3 datos pendientes
- **Status:** pending

## Decisions Made
| Decision | Rationale |
|----------|-----------|
| Mantener `com.lightning.player` | Usuario lo confirmó; solo se corrigió la ubicación del `MainActivity` |
| Metadatos con `MediaStore.createWriteRequest` | Cumple Play sin `MANAGE_EXTERNAL_STORAGE`; una confirmación por archivo |
| Android < 11 sin edición | No existe `createWriteRequest`; mensaje claro en vez de fallo silencioso |
| "Quitar" pasa a "Ocultar" hasta recargar | Usuario lo confirmó; no se borra ningún archivo del dispositivo |
| Keystore, email y URL diferidos | Usuario los dará después |
| `permission_handler ^12.0.3` | rama 13 exige compileSdk 37 con AGP 9.1; 12.x resuelve android 13.0.1 |

## Errors Encountered
| Error | Resolution |
|-------|------------|
| Firma incorrecta de `updateMetadata` | API real: callback `void Function(ParserTag)` |
| `permission_handler_android` 14 exige SDK 37 | Downgrade controlado a 12.0.3 |
| Build AAB en background | Sin relanzar; esperar notificación automática |
