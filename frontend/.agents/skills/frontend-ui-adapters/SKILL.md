---
name: frontend-ui-adapters
description: Patrón real de acceso a datos del frontend (servicio API, adapter y facade). Úsala cuando conectes una pantalla con un endpoint del backend o agregues un modelo o adapter.
---

# Acceso a datos: API, adapter y facade

## Cuándo usar esta skill

- Al consumir un endpoint nuevo del backend.
- Al agregar un modelo de vista o un DTO.
- Al crear o modificar una facade.

## Cómo usarla

### 1. Las tres piezas

| Pieza | Ubicación | Responsabilidad |
| :--- | :--- | :--- |
| `<contexto>-api.ts` | `core/services/<contexto>/` | `HttpClient` + `API_URL`; devuelve `Observable` tipado con `ApiResponse<T>`. Sin estado. |
| `<nombre>.adapter.ts` | `core/adapters/` | Función pura DTO → modelo de vista. Exportada por `core/adapters/index.ts`. |
| `<nombre>-facade.ts` | `core/services/<contexto>/` | Estado con Signals, ejecuta la petición con `AsyncState` y aplica el adapter. |

### 2. Reglas

1. DTOs y modelos van en `core/models/<contexto>/` con su `index.ts`.
2. La página consume la facade; nunca el API ni `HttpClient`.
3. Los errores HTTP los expone `AsyncState.error`; no hay `try/catch` en componentes.
4. URLs construidas con `inject(API_URL)` y la ruta versionada del backend (`/api/v1/<Contexto>/...`).
5. Cada pieza nueva se exporta en el barril de su carpeta.
