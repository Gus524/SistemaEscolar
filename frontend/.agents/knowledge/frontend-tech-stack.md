---
name: frontend-tech-stack
description: Runtime, librerías, pruebas y convenciones de inyección reales del frontend Angular 20.
domain: frontend
---

# Stack técnico del frontend

## Runtime y herramientas

- **Angular 20** con componentes standalone, `provideZonelessChangeDetection()` y Signals (`signal`, `computed`, `input`, `output`).
- **TypeScript 5.9**, SSR con `@angular/ssr`.
- **Gestor de paquetes:** `bun` (`bun.lock`).
- **Proyecto Angular único:** la organización por contextos es por carpetas (ver `frontend-architecture.md`).

## Pruebas

- **Unitarias:** Vitest mediante el builder `@angular/build:unit-test` (`ng test`), con `TestBed` y Angular Testing Library (`@testing-library/angular`, `@testing-library/jest-dom`).
- **E2E:** Playwright (`e2e/`, `playwright.config.ts`).
- Ejecución acotada: `bun run test:scoped --scope=frontend --bc=<contexto>`.

## Convenciones

1. **Servicios API** (`*-api.ts`): `@Injectable({ providedIn: 'root' })`, inyectan `HttpClient` y `API_URL`.
2. **Facades** (`*-facade.ts`): `@Injectable()` sin `providedIn`; se proveen en la página que las usa. Exponen Signals de solo lectura.
3. **Componentes:** `input()`/`output()` en lugar de `@Input`/`@Output`; plantilla y estilos inline o en archivo, sin sufijo `.component`.
4. **Formularios:** Reactive Forms tipados (`FormGroup`, `FormControl`). Angular 20 no tiene Signal Forms.
5. **Prohibido** introducir `zone.js` en código nuevo, `NgModule` o dependencias de estado global (NgRx) sin ADR.
