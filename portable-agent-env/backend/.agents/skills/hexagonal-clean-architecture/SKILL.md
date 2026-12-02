---
name: hexagonal-clean-architecture
description: Enforces Monolithic Modular layer boundaries, port/adapter isolation, and application response patterns in .NET 10. Use when creating project references, domain ports, infrastructure adapters, or API controllers.
---

# Hexagonal Clean Architecture Skill

Layer boundary linters, port/adapter isolation rules, and application response patterns in C# / .NET 10.

## When to use this skill

- Use this skill when verifying layer dependencies between Domain, Application, Infrastructure, and WebAPI projects.
- Use this skill when defining Port interfaces inside Domain or Application.
- Use this skill when implementing `Response<T>` wrappers for application use cases.

## How to use it

### 1. Architectural Invariants

1. **Core Isolation:** `Domain` and `Application` layers MUST NOT reference infrastructure or third-party packages, except `Microsoft.Extensions.Logging.Abstractions`, `Microsoft.Extensions.DependencyInjection.Abstractions`, and `Mapperly`.
2. **Ports & Adapters Communication:** All external interactions (Persistence, Messaging, File Storage) MUST occur through Interfaces (Ports) declared inside `Domain` or `Application`.
3. **Application Flow & Response Handling:** Every Application Command/Query Handler MUST return `Response<T>`. Web API Controllers MUST inherit from `BaseApiController` and unwrap responses using `HandleResult(response)`.
4. **Bounded Context Isolation:** Circular dependencies between Bounded Context projects are prohibited.
