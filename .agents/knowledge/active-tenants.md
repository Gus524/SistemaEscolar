---
name: active-tenants
description: Definición de tenant (Institución/plantel), estado actual del aislamiento multi-tenant y reglas que todo cambio debe respetar.
domain: cross-cutting
---

# Tenants del SistemaEscolar

## Qué es un tenant

Un tenant es una **Institución (plantel)**: entidad `Institucion`, llave `IdInst`. El esquema objetivo es **base de datos compartida con columna discriminadora** (ver capítulo 3.2.7 del protocolo de tesis).

## Estado actual (diciembre 2026)

- **No existe aislamiento multi-tenant implementado.** No hay columna `TenantId`, ni `ITenantProvider`, ni `HasQueryFilter` en `ApplicationDbContext`.
- La institución se llega por relaciones: `Carrera.IdInst`, `Edificio`, `Gestion`. Un alumno pertenece a una institución a través de `HistorialAcademico → PlanEstudios → Carrera → IdInst`.
- Casi todas las lecturas pasan por **vistas SQL** (`Persistence/Views`, mapeadas con `ToView`). Un filtro global de EF Core no las cubre por sí solo: la vista también debe filtrar o exponer `IdInst`.

## Invariantes vigentes (aplican desde hoy)

1. **Prohibido `IgnoreQueryFilters()`** en cualquier capa. Cuando exista el filtro de tenant, saltarlo expondría datos de otra institución. Ver `/backend/.agents/rules/tenant-isolation-policy.md`.
2. **Ninguna regla de negocio se ramifica por institución** (`if (idInst == 3)`). Las diferencias entre planteles se modelan con datos o configuración.
3. Una consulta nueva que devuelva datos de alumnos, docentes o grupos debe poder filtrarse por institución: incluye la relación con `Carrera`/`IdInst` o documenta en `intent.md` por qué no aplica.
