---
name: cqrs-application-handlers
description: Custom in-house Mediator pattern blueprints for C# 14 / .NET 10 Commands and Queries. Use when implementing Application use cases, MediatR handlers, or read-only IQueryExecutor handlers.
---

# CQRS Application Handlers Skill

Blueprints for C# 14 / .NET 10 Commands (`ICommandHandler`) and Queries (`IQueryHandler` with `IQueryExecutor` across layer boundaries).

## When to use this skill

- Use this skill when implementing Application Use Case Command Handlers inside `Core.[Context].Application.Features.[Feature].Commands`.
- Use this skill when defining Query contracts in `Application` and implementing read-only Query Handlers in `Persistence` or `Common.Services`.
- Use this skill when auditing layer boundary segregation between read queries and write commands.

## How to use it

### 1. Layer Boundary Rules

- **Query Request Contract & DTO (`IRequest<TResponse>` & DTOs):** MUST be defined inside `Application` (`Core.[Context].Application.Features.[Feature].Queries`).
- **Concrete Query Handler (`IQueryHandler` using `IQueryExecutor`):** MUST be implemented in `Persistence` / `Common.Services` (e.g., `Common.Services.[Context].Queries`).
- **Commands & Handlers (`ICommandHandler`):** Reside inside `Application`, mutating domain state via Aggregate Roots and `IUnitOfWork`.

### 2. Code Blueprints

```csharp
// Command Handler (In Application Layer)
public record RegistrarPrestamoCommand(int TenantId, string RfcSolicitante, decimal MontoSolicitado) : IRequest<PrestamoDto>;

public class RegistrarPrestamoCommandHandler(
    IPrestamoRepository prestamoRepository,
    IUnitOfWork unitOfWork
) : ICommandHandler<RegistrarPrestamoCommand, PrestamoDto>
{
    public async Task<Response<PrestamoDto>> Handle(RegistrarPrestamoCommand request, CancellationToken cancellationToken)
    {
        var id = PlantillaPrestamoId.New();
        var aggregate = PlantillaPrestamo.CrearNueva(id, request.RfcSolicitante, Dinero.De(request.MontoSolicitado));
        prestamoRepository.Add(aggregate);
        await unitOfWork.SaveChangesAsync(cancellationToken);
        return Response.Success(new PrestamoDto(aggregate));
    }
}
```
