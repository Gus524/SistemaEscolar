---
name: frontend-testing-strategy
description: Pruebas unitarias del frontend con Vitest, TestBed y Angular Testing Library, y su ejecución acotada. Úsala cuando escribas pruebas de frontend en la fase RED o las ejecutes.
---

# Estrategia de pruebas del frontend

## Cuándo usar esta skill

- En la Fase 2 (RED) de una tarea con alcance `frontend` o `fullstack`.
- Al probar facades, adapters o componentes.

## Cómo usarla

### 1. Herramientas

- **Vitest** (`describe`, `it`, `expect`, `vi`) importado de `vitest`, ejecutado por `ng test` (builder `@angular/build:unit-test`).
- **TestBed** con `provideZonelessChangeDetection()`.
- **Angular Testing Library** (`render`, `screen`) para componentes.
- Archivos `*.spec.ts` junto al archivo probado.

### 2. Reglas

1. **Adapters:** pruebas puras sin TestBed (entrada DTO → modelo esperado).
2. **Facades:** `TestBed` con el `*-api.ts` sustituido por un doble (`{ provide: HorarioApi, useValue: { getAlumnoHorario: vi.fn() } }`).
3. **Componentes:** se prueba lo que ve el usuario (texto, roles accesibles), no detalles internos.
4. **Estructura Dado/Cuando/Entonces** con comentarios cortos.
5. **Ejecución:** solo con `bun run test:scoped --scope=frontend --bc=<contexto>`.

### 3. Ejemplo

```typescript
import { describe, it, expect } from 'vitest';
import { carreraAdapter } from './carrera.adapter';

describe('carreraAdapter', () => {
  it('expone la abreviatura y el número de semestres', () => {
    // Dado
    const respuesta = { abrCarr: 'ISC', numeroSemestres: 8 };
    // Cuando
    const carrera = carreraAdapter(respuesta as never);
    // Entonces
    expect(carrera.abreviatura).toBe('ISC');
    expect(carrera.semestres).toBe(8);
  });
});
```
