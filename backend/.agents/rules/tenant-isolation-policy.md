---
name: tenant-isolation-policy
description: Reglas obligatorias de aislamiento multi-tenant (Institución/plantel) en la capa de persistencia.
scope: backend
type: security-policy
---

# Política de aislamiento por institución

El tenant es la `Institucion` (`IdInst`). Definición y estado actual: `/.agents/knowledge/active-tenants.md`.

## Reglas vigentes

1. **Prohibido `IgnoreQueryFilters()`** en cualquier archivo `.cs` del backend, con o sin argumentos. La verificación de la Fase 3 (`bun run qa:init-report`) lo detecta y bloquea el avance.
2. **Prohibido filtrar por institución con valores fijos** (`Where(x => x.IdInst == 1)`). La institución sale siempre del usuario autenticado.
3. **Consultas nuevas sobre alumnos, docentes, grupos o inscripciones** deben poder filtrarse por institución (relación con `Carrera.IdInst` o columna `IdInst` en la vista).

## Cuando se implemente el filtro de tenant (requiere tarea ODD + ADR)

1. Puerto `ITenantProvider` en `Application/Interfaces/` con `int CurrentInstitucionId { get; }`, implementado en `WebApi/Services/` a partir del claim del JWT.
2. Filtro global en `ApplicationDbContext.OnModelCreating` con `HasQueryFilter(...)` que use el proveedor.
3. **EF Core 9 admite un solo filtro por entidad.** Si también hay borrado lógico, combina ambas condiciones en la misma expresión. Los *Named Query Filters* (`TenantIsolationFilter`, `SoftDeleteFilter`) del protocolo de tesis son de EF Core 10 y solo se usan tras migrar de versión.
4. Las vistas SQL usadas por repositorios de lectura exponen `IdInst` y se filtran en el repositorio o en la vista.
5. Prueba de integración obligatoria con dos instituciones: una consulta autenticada como la institución A no devuelve registros de B.
