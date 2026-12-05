---
name: frontend-architecture
description: Estructura real de carpetas del frontend Angular 20 (proyecto único organizado por carpetas), su correspondencia con los contextos del backend y las reglas de frontera.
domain: frontend
---

# Arquitectura del frontend (estado real)

Proyecto: `frontend/SistemaEscolarFront/` (Angular 20, standalone, zoneless). Alias de importación: `@app/*` → `src/app/*`.

## Estructura

```
src/app/
├── core/                       ← acceso a datos y piezas transversales
│   ├── services/<contexto>/    ← *-api.ts (HttpClient) + *-facade.ts (estado con Signals) + index.ts
│   ├── models/<contexto>/      ← modelos de vista y DTOs + index.ts
│   ├── adapters/               ← funciones puras DTO → modelo + index.ts
│   ├── guards/ interceptors/ contexts/ config/ enums/ utils/ layout/
├── features/<rol>/<feature>/   ← alumno | docente | gestion | common | login
│   ├── pages/<pagina>/         ← componentes contenedores (smart), enrutados
│   ├── component/ o services/  ← piezas propias de la feature
│   └── shared/                 ← piezas compartidas dentro del rol
└── shared/
    ├── ui/<componente>/        ← componentes presentacionales (dumb)
    └── types/                  ← tipos compartidos + index.ts
```

## Isomorfismo con el backend

El protocolo de tesis pide replicar los contextos del backend con carpetas `feature/`, `data-access/`, `ui/` y `utility/`. En este repositorio esas categorías ya existen con otros nombres:

| Categoría del protocolo | Carpeta real |
| :--- | :--- |
| `feature/` (smart, contenedores) | `features/<rol>/<feature>/pages/` |
| `data-access/` (HTTP, DTOs, estado) | `core/services/<contexto>/`, `core/models/<contexto>/`, `core/adapters/` |
| `ui/` (dumb, presentacionales) | `shared/ui/` y `features/**/component/` |
| `utility/` (funciones y tipos puros) | `core/utils/`, `shared/types/` |

El nombre de `<contexto>` coincide con el contexto del backend (ver `/.agents/knowledge/bounded-context-map.md`).

## Reglas de frontera (las verifica `bun run verify:frontend-invariants`)

1. **Barriles:** cada carpeta de `core/services/*`, `core/models/*`, `core/adapters`, `core/guards`, `core/enums` y `shared/types` tiene `index.ts`.
2. **Sin imports profundos entre carpetas:** desde fuera de `core/services/horario/` se importa `@app/core/services/horario`, no `@app/core/services/horario/horario-api`.
3. **Presentacionales sin datos:** los componentes de `shared/ui/` y de carpetas `component/`/`components/` no importan `@app/core/services` ni `HttpClient`; reciben datos con `input()` y emiten con `output()`.
4. **Anti-Divitis:** las plantillas usan HTML semántico (`main`, `section`, `article`, `header`, `nav`, `fieldset`, `ul/li`, `table`) y no anidan más de 3 `<div>` seguidos.
