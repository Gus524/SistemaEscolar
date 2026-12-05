---
name: ubiquitous-language
description: Canonical business glossary and translation rules across all 11 active tenants. Use when naming domain models, factory methods, CQRS handlers, DTOs, Signal stores, or UI components.
---

# Ubiquitous Language Skill

Canonical business glossary and Spanish naming rules across all 11 active tenants in the domain ecosystem.

## When to use this skill

- Use this skill when naming C# Aggregates, Entities, Value Objects, Domain Events, Application Commands/Queries, or DTOs.
- Use this skill when naming TypeScript frontend Models, Signal Stores, ApiServices, and UI Facades.
- Use this skill when writing static domain factory methods or state transition functions.

## How to use it

### 1. Spanish Identifier Mandate (Domain Naming Rule)

- **Backend (C#) & Frontend (TypeScript):** ALL business domain concepts MUST use **Spanish identifiers directly in code**.
  - *Backend Example:* `public class Prestatario`, `public class EstadoCuenta`, `public record PagoAutorizado`.
  - *Frontend Example:* `export interface Prestatario`, `export class EstadoCuentaFacade`.
- **Factory Method Naming Invariant:** ALL static factory methods or state transition methods within Domain objects MUST use Spanish verbs instead of English defaults.
  - *Prohibited:* `Create()`, `New()`, `Next()`, `Generate()`
  - *Mandatory:* `Nuevo()`, `Siguiente()`, `Generar()`, `Autorizar()`
- **Infrastructure Boilerplate:** Standard technical patterns use standard technical English (`DbContext`, `IRepository<T>`, `ApiService`, `HttpClient`, `Component`).

### 2. Core Terminology Matrix

| English Term | Spanish Term | Primary Bounded Context |
| :--- | :--- | :--- |
| **Borrower** | Prestatario | Loans (Préstamos) |
| **Beneficiary** | Beneficiario | IAM / Common |
| **Loan Template** | Plantilla Préstamo | Products (Productos) |
| **Accessory** | Accesorio | Products (Productos) |
| **Tenant** | Fideicomiso | Common |
| **Yield** | Rendimiento | Savings (Ahorros) |
| **Settlement** | Finiquito / Liquidación | Operations (Operaciones) |
