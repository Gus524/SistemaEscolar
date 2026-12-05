---
name: backend-abstractions-catalog
description: Abstracciones transversales reales del backend que todo caso de uso debe reutilizar antes de crear otras.
domain: backend
---

# Catálogo de abstracciones del backend

Reutiliza estas piezas antes de crear una nueva. Si un caso de uso necesita algo que no está aquí, se discute en `intent.md`.

| Abstracción | Ubicación | Propósito | Regla de uso |
| :--- | :--- | :--- | :--- |
| `Response<T>` | `Application/Wrapper/Response.cs` | Envoltura estándar de respuesta (`Success`, `Created`, `NoContent`, `Fail`, `NotFound`, …) | Todo handler de MediatR devuelve `Response<T>`. |
| `ErrorType` / `SuccessType` | `Application/Wrapper/` | Tipo de error o éxito para traducir a HTTP | `BaseApiController.HandleResult` los convierte en código HTTP. |
| `ApiException` | `Application/Exceptions/ApiExceptions.cs` | Error de negocio esperado → HTTP 400 | Úsala en Application para reglas violadas que el usuario debe ver. |
| `ValidationException` | `Application/Exceptions/ValidationException.cs` | Errores de FluentValidation → HTTP 400 con lista | La lanza `ValidationBehaviour`; no la lances a mano. |
| `ValidationBehaviour<TReq,TRes>` | `Application/Behaviours/` | Pipeline de MediatR que ejecuta los validadores | Cada comando/query con entrada tiene su `*Validator` de FluentValidation. |
| `ErrorHandlerMiddleware` | `WebApi/Middleware/` | Traduce excepciones a JSON `Response<string>` | `ApiException`/`ValidationException` → 400; cualquier otra → 500. |
| `BaseApiController` | `WebApi/Controllers/BaseApiController.cs` | Ruta versionada `api/v{version}/[controller]` y `HandleResult` | Los controllers heredan de aquí y solo llaman `mediator.Send(...)`. |
| `IRepositoryAsync<T>` / `IReadRepositoryAsync<T>` | `Application/Interfaces/IRepositoryAsync.cs` (Ardalis.Specification) | Repositorio genérico de agregados | Lecturas/escrituras de entidades vía especificaciones. |
| Especificaciones | `Application/Specifications/<Contexto>/` | Consultas con `Include` sobre agregados | Una especificación por forma de carga del agregado. |
| Repositorios de lectura | `Application/Interfaces/I*Repository.cs` → `Persistence/Repository/` | Lecturas sobre vistas SQL que devuelven DTOs | Para pantallas de solo lectura; no mutan estado. |
| `ICurrentUserService` | `Application/Interfaces/` → `WebApi/Services/CurrentUserService.cs` | Usuario autenticado (`UserName` = boleta o RFC) y su rol | Úsalo para saber quién ejecuta el caso de uso; nunca leas `HttpContext` en Application. |
| AutoMapper `GeneralProfile` | `Application/Mappers/`, `Persistence/Mappers/` | Mapeo DTO ↔ vista/entidad | Registra los mapeos nuevos en el perfil de su capa. |
| `HorarioTemporal` / `HorarioBloque` | `Domain/ValueObjects/` | Horario de un grupo y detección de empalmes | Toda validación de empalme usa `ComprobarEmpalme`. |
