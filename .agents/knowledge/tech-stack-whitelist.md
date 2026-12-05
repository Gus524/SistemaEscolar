---
name: tech-stack-whitelist
description: Entornos de ejecución autorizados y reglas globales de dependencias del SistemaEscolar.
domain: cross-cutting
---

# Stack técnico autorizado

Detalle por capa:
- **Backend (.NET 8 / C# 12):** `/backend/.agents/knowledge/backend-tech-stack.md`
- **Frontend (Angular 20, organizado por carpetas):** `/frontend/.agents/knowledge/frontend-tech-stack.md`

## Invariantes globales

1. **Versiones reales del repositorio:** .NET 8 (`global.json`), EF Core 9 con Pomelo MySQL, Angular 20. El protocolo de tesis menciona .NET 10 / EF Core 10 / Angular 18+ como objetivo; **no uses APIs de esas versiones** (por ejemplo, *Named Query Filters* de EF Core 10) mientras el repositorio no migre. Una migración de versión exige ADR.
2. **Herramientas del entorno agéntico:** los scripts de gobernanza se ejecutan con `bun run <script>` desde la raíz. El frontend usa `bun` como gestor de paquetes (`frontend/SistemaEscolarFront/bun.lock`).
3. **Dependencias nuevas:** agregar un paquete NuGet o npm modifica un `*.csproj` o `package.json`, lo que `bun run adr:check` marca como cambio con impacto arquitectónico.
4. **Fronteras de capas:** se respetan siempre (ver `hexagonal-clean-architecture` y `angular-signals-reactivity`).
