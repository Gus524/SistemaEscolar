---
name: angular-signals-reactivity
description: Reglas de reactividad con Signals, fronteras de carpetas y barriles del frontend Angular 20 sin Nx. Úsala cuando crees o modifiques facades, páginas, servicios API o la estructura de carpetas del frontend.
---

# Reactividad con Signals y fronteras del frontend

Estructura completa: `/frontend/.agents/knowledge/frontend-architecture.md`.

## Cuándo usar esta skill

- Al crear una facade o una página nueva.
- Al decidir en qué carpeta va un archivo del frontend.
- Al escribir imports entre carpetas.

## Cómo usarla

### 1. Reglas

1. **Estado con Signals:** las facades guardan estado en `signal()` privados (`#horario`) y exponen versiones de solo lectura (`asReadonly()`) o `computed()`.
2. **Peticiones con `AsyncState`:** `loading` y `error` salen de `core/utils/async-state.util.ts`, no de banderas manuales.
3. **Flujo de datos:** página (smart) → facade → `*-api.ts` → `HttpClient`. Las páginas no inyectan `HttpClient`.
4. **Transformaciones en adapters:** la facade convierte la respuesta con una función de `core/adapters/`.
5. **Barriles obligatorios** en `core/services/*`, `core/models/*`, `core/adapters`, `core/guards`, `core/enums`, `shared/types`.
6. **Imports entre carpetas por barril:** `@app/core/services/horario`, nunca `@app/core/services/horario/horario-api` desde fuera de esa carpeta.

### 2. Ejemplo

```typescript
// ✅ Facade: estado privado, lectura pública, carga con AsyncState
@Injectable()
export class AlumnoHorarioFacade {
  private api = inject(HorarioApi);
  private _async = new AsyncState();
  #horario = signal<HorarioTableModel[] | null>(null);
  horario = this.#horario.asReadonly();
  loading = this._async.loading;
}
```
