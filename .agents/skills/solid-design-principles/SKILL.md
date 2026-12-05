---
name: solid-design-principles
description: Application of SOLID design principles to enforce scalable and maintainable architectures. Use when designing domain classes, applying the Open/Closed Principle (OCP), or segregating interfaces.
---

# SOLID Design Principles Skill

Application of SOLID design principles to enforce scalable and maintainable architectures across backend and frontend codebases.

## When to use this skill

- Use this skill when designing domain models, aggregate roots, or application use case handlers.
- Use this skill when extending system functionality to ensure compliance with the Open/Closed Principle (OCP).
- Use this skill when defining application port interfaces or repository contracts.

## How to use it

### 1. Open/Closed Principle (OCP) Invariant

Software entities MUST be open for extension, but closed for modification.
- **Zero Core Mutation:** Adding new features, business rules, or configurations MUST NOT require modifying existing core domain models or base handlers.
- **Extension Hooks:** Extend code via Strategy Patterns, Dependency Injection, Polymorphism, or Decorators instead of hardcoding `if/switch` branching that mutates core logic.
- **OCP Breach:** Adding `if (type == "NewProduct")` inside an existing core domain class is a critical OCP violation.

### 2. Interface Segregation & Single Responsibility

- Follow the Deep Modules philosophy: SRP means a class is responsible for a single cohesive aspect of business logic, NOT that a module should only have one line of code.
- Segregate interfaces logically by role (`ICommand`, `IQuery`, `IReadOnlyRepository`) rather than creating monolithic god interfaces (`IEverythingService`).
