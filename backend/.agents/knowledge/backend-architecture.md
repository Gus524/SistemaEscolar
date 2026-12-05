---
name: backend-architecture
description: Monolithic Modular structural topology, layer rules, and multi-tenant proxy mechanics.
domain: backend
---

# Monolithic Modular Architecture

## Bounded Context Project Structure
Each Bounded Context (BC) is organized as an isolated C# Class Library with strict internal boundaries:
1. **Domain**: Aggregates, Entities, Value Objects, Domain Services, and Domain Events. ZERO external dependencies.
2. **Application**: Use Case Handlers (Commands/Queries), DTOs, Port Interfaces, and FluentValidators. Returns `Response<T>`.
3. **Infrastructure (Adapters Out)**: EF Core DbContexts, Table Configurations, External API Adapters, and Logging.
4. **Presentation (Adapters In)**: ASP.NET Core Web API Controllers translating `Response<T>` to HTTP status codes.

## Multi-Tenancy Architecture
- Multi-tenancy is resolved on every request via the `X-Tenant-ID` HTTP header.
- Persistence resolution MUST execute through `TenantRepositoryProxy`, dynamically routing queries to the correct isolated SQL Server database context.

## Key Rule
Communication between Core Domains MUST be via **Domain Events** (Asynchronous) to maintain low coupling.
