---
scope: backend
description: Design and implementation lessons learned for backend C# domain code.
---

# Backend Design & Implementation Lessons Learned Registry

### Lesson: Prefer Namespace Directives Over Inline Fully Qualified Type Names
- **Context**: Backend C# Domain / Value Objects / Aggregate Instantiation
- **Anti-Pattern**: Using inline fully qualified namespaces (e.g. `Core.Productos.Domain.PlantillasPrestamos.TipoPrestamo.Ordinario`) inside code or test assertions.
- **Corrected**: Always add explicit `using` directives at the top of the file (e.g. `using Core.Productos.Domain.PlantillasPrestamos;`) to keep code clean and readable.

### Lesson: Encapsulate Domain Operations on Aggregate Roots (No Logic Leakage to Command Handlers)
- **Context**: Backend CQRS Command Handlers / Aggregate Root Operations (e.g. `ClonarPlantilla`)
- **Anti-Pattern**: Writing business logic (cloning properties, iterating accessories, evaluating rules) inside CQRS Command Handlers instead of exposing an explicit method on the Aggregate Root.
- **Corrected**: Always encapsulate domain behavior on the Aggregate Root (e.g. `plantilla.Clonar(nuevoId, nuevoNombre, nuevaPeriodicidad)`). Command Handlers must only orchestrate retrieving the aggregate, invoking aggregate methods, and persisting.

### Lesson: Prefer Mapperly for Object-to-Object Mapping (No Manual Mapping in Handlers)
- **Context**: CQRS Handlers / DTO Transformations
- **Anti-Pattern**: Implementing private manual mapping methods (`MapToDto`, switch statements over type hierarchies) inside application command or query handlers.
- **Corrected**: Use Mapperly mappers or dedicated mapping abstractions to handle Domain -> DTO transformations cleanly.

### Lesson: Domain Encapsulation for ID Generation (No Random in Application Layer)
- **Context**: Value Objects / Strongly Typed Aggregate Root IDs (`PlantillaPrestamoId`)
- **Anti-Pattern**: Using `Random.Shared.Next()` or arbitrary pseudo-random generators inside Application Command Handlers to generate aggregate identifiers.
- **Corrected**: Encapsulate ID creation inside domain factory methods, strongly typed ID factories (e.g. `PlantillaPrestamoId.New()`), or persistence identity strategies.

## Proposed Future Technical Enhancements

### Roadmap Item: Native .NET Architecture Unit Tests (`ArchitectureTests.cs`)
- **Objective**: Enforce backend DDD and layer invariants natively inside `dotnet test` / `bun run qa:coverage` without relying on external TS scripts.
- **Location**: `backend/tests/Fideicomisos.ArchitectureTests/DDDArchitectureTests.cs` (or standard test project).
- **Invariants to Enforce**:
  1. `CommandHandlers_ShouldNotUse_SystemRandom()`
  2. `Application_DTO_Transformations_ShouldUse_MapperlyAttributes()`
  3. `CommandHandlers_ShouldBeThin_And_DelegateTo_AggregateMethods()`

