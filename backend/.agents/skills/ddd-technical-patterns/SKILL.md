---
name: ddd-technical-patterns
description: Technical C# 14 / .NET 10 implementation blueprints for Aggregate Roots, Value Objects, and Domain Events. Use when authoring core domain models, value object structs, or domain event records.
---

# DDD Technical Patterns Skill

Implementation blueprints for Aggregate Roots, Value Objects, and Domain Events in C# 14 / .NET 10.

## When to use this skill

- Use this skill when modeling backend Aggregate Roots, enforcing private constructors and static factory methods.
- Use this skill when creating strongly-typed Value Objects (`readonly record struct` vs `readonly record`).
- Use this skill when defining immutable Domain Event records in past tense.

## How to use it

### 1. Technical Rules & Blueprints

```csharp
// 1. Aggregate Root (Design by Contract)
public sealed class PlantillaPrestamo : AggregateRoot<PlantillaPrestamoId>
{
    public string Nombre { get; private set; }
    public Dinero CapitalMaximo { get; private set; }

    private PlantillaPrestamo(PlantillaPrestamoId id, string nombre, Dinero capitalMaximo) : base(id)
    {
        Nombre = nombre;
        CapitalMaximo = capitalMaximo;
    }

    public static PlantillaPrestamo CrearNueva(PlantillaPrestamoId id, string nombre, Dinero capitalMaximo)
    {
        if (string.IsNullOrWhiteSpace(nombre))
            throw new DomainException(NombreRequerido);

        var plantilla = new PlantillaPrestamo(id, nombre, capitalMaximo);
        plantilla.AddDomainEvent(new PlantillaDePrestamoCreada(id));
        return plantilla;
    }
}

// 2. Value Objects
public readonly record struct PlantillaPrestamoId(int Value); // Allocation-free wrapper
public readonly record Nombre(string Primer, string ApellidoPaterno); // Complex VO

// 3. Domain Events
public record PlantillaDePrestamoCreada(PlantillaPrestamoId Id) : DomainEvent;
```

### 2. Verification Invariants

- Anemic entities with public parameterless constructors or public setters are rejected.
- Primitive obsession on Entity IDs is prohibited; IDs must use strongly-typed `readonly record struct`.
- Mutating operations MUST be encapsulated inside the Aggregate Root; external `foreach` mutation loops in handlers are prohibited.
