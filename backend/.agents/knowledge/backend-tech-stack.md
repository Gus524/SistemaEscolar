---
name: backend-tech-stack
description: Runtime, paquetes autorizados por capa y dependencias prohibidas del backend real.
domain: backend
---

# Stack técnico del backend

## Runtime

- **.NET 8 / C# 12** (`global.json` → SDK 8.0, `TargetFramework` `net8.0`). Constructores primarios y expresiones de colección (`[]`) permitidos.
- **EF Core 9** con **Pomelo.EntityFrameworkCore.MySql 9** sobre **MySQL 8** (`docker-compose.yml`).
- **Vistas, procedimientos y triggers SQL** en `Persistence/SqlScripts/`, aplicados por `DbSeeder`.

## Paquetes por capa

| Capa | Autorizados |
| :--- | :--- |
| `Domain` | Solo la BCL de .NET. (`Microsoft.Extensions.DependencyInjection.Abstractions` está referenciado pero no se usa: no agregues usos.) |
| `Application` | MediatR 13, FluentValidation 12, AutoMapper 13, Ardalis.Specification 9 |
| `Persistence` | EF Core 9, Pomelo MySQL 9, Ardalis.Specification.EntityFrameworkCore |
| `Identity` | ASP.NET Core Identity, `System.IdentityModel.Tokens.Jwt` |
| `WebApi` | ASP.NET Core 8, JwtBearer, Asp.Versioning, Swashbuckle, Scalar |
| Pruebas | xUnit 2.5, FluentAssertions 8, Moq 4, Microsoft.AspNetCore.Mvc.Testing, Testcontainers.MySql |
| Arquitectura | NetArchTest.eNhancedEdition (proyecto `SistemaEscolar.ArchitectureTests`) |

## Prohibido

- En `Domain`: EF Core, MediatR, AutoMapper, FluentValidation, ASP.NET Core o cualquier tipo de `Application`/`Persistence`.
- En `Application`: EF Core (`Microsoft.EntityFrameworkCore`), `DbContext`, tipos de `Persistence`, `Identity` o `WebApi`.
- APIs de EF Core 10 o .NET 10 (no disponibles en el repositorio).
