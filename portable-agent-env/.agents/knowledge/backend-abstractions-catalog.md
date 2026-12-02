---
name: backend-abstractions-catalog
description: Cross-cutting SharedKernel abstractions, interfaces, and core domain primitives for the backend.
domain: backend
---

# SharedKernel Core Abstractions Catalog

| Abstraction | Layer / Path | Purpose | Mandatory Usage Rule |
| :--- | :--- | :--- | :--- |
| `Response<T>` | `Core.SharedKernel.Application.Wrappers` | Standardized API output wrapper | ALL CQRS Handlers & Controllers MUST return `Response<T>` |
| `Unit` | `Core.SharedKernel.Application.Wrappers` | Functional void type representation | Use for CQRS commands that return no payload |
| `IPipelineBehavior<T,R>` | `Core.SharedKernel.Application.Mediator` | CQRS pipeline interceptor | Mandatory for cross-cutting Validation and Exception handling |
| `DomainException` | `Core.SharedKernel.Domain.Exceptions` | Domain invariant violation signal | Use ONLY for structural invariant guards in VOs and Entity constructors |
| `DomainExceptionBehavior<T,R>` | `Core.SharedKernel.Application.Behaviors` | CQRS domain exception interceptor | Captures `DomainException` and converts it to `Response.BusinessFail<T>(error)` |
| `OutboxDomainEventsInterceptor` | `Common.Interceptors` | Event Sourcing / Outbox interceptor | Automatically captures and persists domain events on DbContext commit |
