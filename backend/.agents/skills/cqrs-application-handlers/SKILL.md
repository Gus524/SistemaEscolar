---
name: cqrs-application-handlers
description: Convenciones reales de comandos, queries, handlers y validadores con MediatR 13 en la capa Application. Úsala cuando implementes o modifiques un caso de uso, su validador o el endpoint que lo expone.
---

# Comandos y queries con MediatR

## Cuándo usar esta skill

- Al crear un comando o query nuevo en `Application/Features/<Contexto>/`.
- Al modificar un handler existente.
- Al exponer un caso de uso en un controller.

## Cómo usarla

### 1. Estructura de carpetas

```
Application/Features/<Contexto>/
├── Commands/<Nombre>/
│   ├── <Nombre>Command.cs            ← IRequest<Response<T>>
│   ├── <Nombre>CommandHandler.cs     ← IRequestHandler<<Nombre>Command, Response<T>>
│   └── <Nombre>CommandValidator.cs   ← AbstractValidator<<Nombre>Command>
└── Queries/<Nombre>/
    ├── <Nombre>Query.cs
    ├── <Nombre>QueryHandler.cs
    └── <Nombre>QueryValidator.cs
```

### 2. Reglas

1. **Comandos mutan agregados** a través de `IRepositoryAsync<T>` + especificaciones y llaman `SaveChangesAsync` una vez.
2. **Queries no mutan nada.** Para pantallas de solo lectura usan un `I<Contexto>Repository` que devuelve DTOs desde vistas SQL.
3. **Handlers delgados:** obtener usuario (`ICurrentUserService`), cargar, invocar el dominio, persistir, devolver `Response<T>`. Sin reglas de negocio en el handler.
4. **Inyección por constructor primario**, como en los handlers existentes.
5. **Mensajes al usuario en español.**
6. **Endpoint:** método en `<Contexto>Controller` con `[Authorize(Roles = "...")]` que solo hace `mediator.Send(...)`.

### 3. Ejemplo

```csharp
public class ValidarReinscripcionCommandHandler(
    ICurrentUserService currentUserService,
    IRepositoryAsync<Inscripcion> inscripcionRepository
) : IRequestHandler<ValidarReinscripcionCommand, Response<bool>>
{
    public async Task<Response<bool>> Handle(ValidarReinscripcionCommand request, CancellationToken ct)
    {
        // cargar agregado → invocar método de dominio → UpdateAsync + SaveChangesAsync
        return Response<bool>.Success(true, "Horario guardado correctamente.");
    }
}
```
