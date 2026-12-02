---
name: dotnet-testing-strategy
description: Guidelines for xUnit, FluentAssertions, NSubstitute, BDD (Given-When-Then), Test Fixtures, and WebApplicationFactory integration tests. Use when writing or executing C# unit and integration tests.
---

# .NET Testing Strategy Skill

Guidelines for xUnit, FluentAssertions, NSubstitute, BDD Given-When-Then, and WebApplicationFactory tests in .NET.

## When to use this skill

- Use this skill when authoring backend unit tests for Aggregate Roots, CQRS Handlers, or Domain Services.
- Use this skill when writing integration tests using `WebApplicationFactory` or test database containers.
- Use this skill when running local TDD chunk verification commands.

## How to use it

### 1. Mandatory Tech Stack & Mocking Policy

- **Test Runner:** xUnit (`[Fact]`, `[Theory]`, `[InlineData]`)
- **Assertions:** FluentAssertions (`.Should().Be()`, `.Should().Throw<T>()`)
- **Mocking Policy (NSubstitute):**
  - Core Domain: 0 Mocks. Use pure C# domain objects only.
  - Application Handlers: Permitted ONLY for external adapter ports (`IEmailSender`).
  - Persistence Infrastructure: 0 Mocks. Use real test databases.

### 2. Given-When-Then Code Blueprint

```csharp
[Fact]
public void Given_InvalidNegativeAmount_When_CreatingOrder_Then_ShouldThrowDomainException()
{
    // Given
    var validCustomerId = CustomerId.New();
    var invalidAmount = Money.From(-100m, "USD");

    // When
    var action = () => Order.Create(OrderId.New(), validCustomerId, invalidAmount);

    // Then
    action.Should().Throw<DomainException>()
          .Which.Error.Should().Be(MontoMenorACero);
}
```

### 3. Test Runner Command

Execute TDD checks exclusively via:
```bash
bun run test:scoped --bc=<BC_NAME> --type=<unit|integration|all> --scope=backend
```
