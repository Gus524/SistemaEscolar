---
name: frontend-abstractions-catalog
description: Abstracciones transversales reales del frontend Angular que todo componente o servicio debe reutilizar.
domain: frontend
---

# Catálogo de abstracciones del frontend

| Abstracción | Ubicación | Propósito | Regla de uso |
| :--- | :--- | :--- | :--- |
| `ApiResponse<T>` | `core/models/api.response.ts` | Envoltura de la respuesta del backend (`succeeded`, `message`, `errors`, `data`) | Los servicios `*-api.ts` tipan sus respuestas HTTP con ella. |
| `API_URL` | `core/config/api.token.ts` | `InjectionToken` con la URL base del backend | Inyéctalo con `inject(API_URL)`; nunca escribas la URL a mano. |
| `tokenInterceptor` | `core/interceptors/token-interceptor.ts` | Agrega el JWT a cada petición | Ya registrado en `app.config.ts`. |
| `BYPASS_AUTH` / `publicContext()` | `core/contexts/public.context.ts` | Marca peticiones públicas (sin token) | Úsalo solo en endpoints sin autenticación (login). |
| Guards (`authGuard`, `publicGuard`, `redirectGuard`, `roleGuard`) | `core/guards/` (barril `index.ts`) | Control de acceso por sesión y rol | Toda ruta nueva declara su guard. |
| `AuthState` | `core/services/auth/` | Sesión del usuario con Signals | Fuente única del usuario actual en el frontend. |
| Facades (`*-facade.ts`) | `core/services/<contexto>/` | Estado de pantalla con Signals sobre un `*-api.ts` | Las páginas consumen facades, no `HttpClient`. |
| `AsyncState` | `core/utils/async-state.util.ts` | Manejo uniforme de `loading`/`error` | Las facades lo usan para ejecutar peticiones. |
| Adapters (`*.adapter.ts`) | `core/adapters/` (barril `index.ts`) | Funciones puras DTO → modelo de vista | Toda transformación de respuesta pasa por un adapter. |
| Componentes presentacionales | `shared/ui/` | UI reutilizable sin estado de servidor | Solo `input()`/`output()`; no inyectan servicios de datos. |
