---
name: hexagonal-clean-architecture
description: Regla de dependencia, puertos y adaptadores del backend .NET 8 del SistemaEscolar. Úsala cuando agregues referencias entre proyectos, definas puertos en Application, implementes adaptadores en Persistence/Identity o escribas controllers.
---

# Arquitectura hexagonal del backend

Topología y deuda actual: `/backend/.agents/knowledge/backend-architecture.md`.

## Cuándo usar esta skill

- Al decidir en qué proyecto va una clase nueva.
- Al definir un puerto (interfaz) o su adaptador.
- Al agregar una referencia de proyecto o un paquete NuGet.
- Al escribir o revisar un controller.

## Cómo usarla

### 1. Dónde va cada cosa

| Necesito… | Va en… |
| :--- | :--- |
| Regla de negocio, invariante, cálculo puro | `Domain` (método del agregado o value object) |
| Caso de uso (orquestar: cargar, invocar dominio, guardar) | `Application/Features/<Contexto>/Commands|Queries/<Nombre>/` |
| Puerto hacia fuera (repositorio, servicio externo, usuario actual) | `Application/Interfaces/I<Nombre>.cs` |
| Consulta de agregado con `Include` | `Application/Specifications/<Contexto>/` |
| Implementación del puerto con EF Core o SQL | `Persistence/Repository/` (+ `Configuration/`, `Views/`) |
| Endpoint HTTP | `WebApi/Controllers/v1/<Contexto>Controller.cs` |
| Registro de dependencias | `ServiceExtensions.cs` de la capa correspondiente |

### 2. Invariantes (las verifican las pruebas de arquitectura)

1. `Domain` no referencia `Application`, `Persistence`, `Identity`, `WebApi`, `Common`, EF Core, MediatR, AutoMapper ni FluentValidation.
2. `Application` no referencia `Persistence`, `Identity`, `WebApi` ni EF Core.
3. Los controllers solo dependen de `IMediator`; nunca de `ApplicationDbContext` ni de repositorios.
4. Los handlers devuelven `Response<T>`; los controllers heredan de `BaseApiController`.
5. Agregar una referencia de proyecto o un paquete es un cambio arquitectónico: `bun run adr:check` lo marca y exige ADR.

### 3. Ejemplo

```csharp
// ✅ Controller delgado (adaptador de entrada)
[HttpPost("inscribirHorario")]
[Authorize(Roles = "Alumno")]
public async Task<IActionResult> InscribirHorario([FromBody] ValidarReinscripcionCommand command)
    => Ok(await mediator.Send(command));

// ❌ Controller que se salta Application
public IActionResult Get() => Ok(dbContext.Inscripcion.ToList());
```
