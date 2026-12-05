---
name: backend-tech-stack
description: Authorized runtime environments, approved packages, and forbidden dependencies.
domain: backend
---

# Approved Technical Stack

## Backend (.NET 10 / C# 14)
- **Runtime & ORM:** .NET 10, Entity Framework Core 10, SQL Server 2022.
- **Domain Events:** Custom dispatcher (`DomainEventDispatcher.cs` + `OutboxDomainEventsInterceptor.cs`).
- **Approved Core Dependencies (Whitelist):**
  - `Microsoft.Extensions.Logging.Abstractions`
  - `Microsoft.Extensions.DependencyInjection.Abstractions`
  - `Mapperly` (for strict 1:1 property mapping).
- **Forbidden in Core:** AutoMapper, MediatR, EntityFrameworkCore, Newtonsoft.Json.
