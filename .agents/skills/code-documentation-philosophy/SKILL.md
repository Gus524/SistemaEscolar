---
name: code-documentation-philosophy
description: Operational directives and technical blueprint for writing high-signal, clean documentation based on A Philosophy of Software Design. Use when writing, reviewing, or refactoring code docstrings, XML summaries, and inline documentation.
---

# Code Documentation Philosophy Skill

High-signal, clean documentation guidelines based on *A Philosophy of Software Design*. This skill forces high-level abstraction summaries, non-obvious business invariants, and design rationale ("why"), while eliminating redundant comments that describe obvious execution mechanics ("how").

## When to use this skill

- Use this skill when authoring domain entity XML summaries (`<summary>`), value objects, or public interfaces.
- Use this skill when reviewing code to ensure comments do not paraphrase code or repeat type/variable names.
- Use this skill when writing business logic comments that document non-obvious assumptions or domain invariants.

## How to use it

### 1. Technical Rules & Boundaries

1. **Document the Invisible:** Comment ONLY what is NOT directly visible in the code: domain invariants, non-obvious assumptions, and interface contracts.
2. **Absolute Prohibition of the Obvious "How":** Line comments that paraphrase code or repeat type, method, or variable names are strictly prohibited.
3. **Self-Descriptive Methods:** Self-descriptive methods or functions MUST NOT contain internal line comments.
4. **High-Level Abstraction Summary:** Every root domain entity, Value Object, or interface MUST contain a summary explaining its responsibility within the Bounded Context.
5. **Density Ceiling:** Comment line ratio MUST NOT exceed 10% of total logical lines in any file.
6. **Codebase Comment Language Mandate:** While system directives are in English, actual text written inside code docstrings (`<summary>`) MUST be in **SPANISH** to honor the domain's Ubiquitous Language.
7. **Deep Modules & True SRP:** Do NOT create shallow, one-line wrapper methods or passthrough classes just to satisfy a false interpretation of the Single Responsibility Principle. Methods MUST provide meaningful abstractions and hide internal complexity.

### 2. Code Blueprints

```csharp
// ❌ INCORRECT: Comments obvious mechanics ("how")
// Verifica si la lista de errores esta vacia
if (errores.Count == 0)
{
    return true;
}

// ✅ CORRECT: Documents abstraction and "why" in Spanish
/// <summary>
/// Encapsula una magnitud monetaria garantizando que no existan operaciones
/// aritméticas entre distintas divisas sin una conversión explícita previa.
/// </summary>
public readonly record struct Dinero
{
    public decimal Monto { get; }
    public Moneda Moneda { get; }

    public Dinero(decimal monto, Moneda moneda)
    {
        if (monto < 0) 
            throw new ArgumentOutOfRangeException(nameof(monto), "El monto no puede ser negativo.");

        Monto = monto;
        Moneda = moneda;
    }
}
```
