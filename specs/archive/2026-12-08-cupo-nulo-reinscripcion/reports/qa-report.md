# Reporte QA: cupo-nulo-reinscripcion
- **Fecha:** 2026-12-08
- **Alcance:** backend
- **Contexto:** Reinscripcion

## Verificaciones automáticas

_Generadas por `bun run qa:init-report`. No las edites: la compuerta de fase lee el resultado guardado en `.sdd/`._

| Verificación | Resultado | Detalle |
|---|---|---|
| Pruebas y cobertura (backend) | PASS | 100% vs 80% · backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarNuevaMateria/ValidarNuevaMateriaCommandHandler.cs: 100.0% (2/2); backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarReinscripcion/ValidarReinscripcionCommandHandler.cs: 100.0% (1/1); backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs: 100.0% (1/1) |
| Pruebas de arquitectura (regla de dependencia, IgnoreQueryFilters) | PASS | Sin violaciones. |
| Integridad de los oráculos RED | PASS | 4 prueba(s) sin cambios desde RED. |
| Linter de gobernanza (lint:agents) | PASS | Sin violaciones. |

RESULTADO_AUTOMATICO: PASS

## Auditoría cualitativa (agente QA)

_Auditoría cualitativa completada._

- [PASSED] Cada invariante y criterio de `intent.md` tiene al menos una prueba. (`GrupoHorarioTests` cubre `null`, `0`, `< 0` y `>= 1`; `ValidarReinscripcionCommandHandlerTests` y `ValidarNuevaMateriaCommandHandlerTests` cubren el rechazo con `ApiException` para `null`, `0` y `-1`, la no persistencia/cortocircuito y el caso feliz; los contratos públicos no cambiaron.)
- [PASSED] Lenguaje Ubicuo respetado en nombres de clases, métodos y modelos. (`GrupoHorario.TieneCupoDisponible()`, propiedades `Disponibles`/`Cupo` y pruebas siguen el glosario canónico en español.)
- [PASSED] Las reglas de negocio viven en el agregado; los handlers solo orquestan. (La regla `Disponibles is >= 1` quedó encapsulada en `Domain.Entities.GrupoHorario.TieneCupoDisponible()`; ambos handlers mapean `HorariosValidacionDto` a `GrupoHorario` y solo orquestan la invocación.)
- [PASSED] Política de errores del backend respetada. (Ambos handlers lanzan `ApiException` al fallar `TieneCupoDisponible()`, sin `IgnoreQueryFilters()` ni alteración del aislamiento multi-tenant.)

## Notas del agente QA

Auditoría sobre los commits `67d2705` (producción) y `8fdf3ca` (pruebas) aprobada: 100 % de cobertura sobre líneas modificadas, oráculos RED íntegros, arquitectura y `lint:agents` sin violaciones, y cumplimiento completo de `intent.md`.

status: PASSED
