---
name: frontend-testing-strategy
description: Angular 22 unit testing strategies for zoneless Signals, ApiServices, Repositories, and Presentational components using Jest and BDD Given-When-Then. Use when writing or executing Angular unit tests.
---

# Frontend Testing Strategy Skill

Technical blueprints for executing unit tests on Angular 22 zoneless Signals, `api/` services, `repository/` command services, and presentational components using Jest.

## When to use this skill

- Use this skill when authoring Jest unit tests for Angular 22 Signals, `api/` HTTP services, or `repository/` services.
- Use this skill when structuring frontend unit tests using the BDD Given-When-Then pattern.
- Use this skill when executing local frontend TDD chunk verification commands.

## How to use it

### 1. Technical Rules & Blueprints

1. **Test Runner & Framework:** Frontend unit tests MUST use **Jest**. Using Jasmine or Karma is strictly prohibited.
2. **Given-When-Then Structure:** Every test block (`it` / `test`) MUST organize assertions into Given, When, and Then sections.
3. **Zoneless Signal Testing:** Test Signals directly without `zone.js` or `fakeAsync`/`tick`.

```typescript
describe('PrestamoRepository', () => {
  let repo: PrestamoRepository;
  let apiMock: jest.Mocked<PrestamoApi>;

  beforeEach(() => {
    // Given: Mocked ApiService instance
    apiMock = { solicitar: jest.fn() } as unknown as jest.Mocked<PrestamoApi>;
    TestBed.configureTestingModule({
      providers: [PrestamoRepository, { provide: PrestamoApi, useValue: apiMock }]
    });
    repo = TestBed.inject(PrestamoRepository);
  });

  it('should trigger solicitar mutation', () => {
    // Given
    apiMock.solicitar.mockReturnValue(of({ success: true, data: undefined, message: 'OK' }));

    // When
    repo.solicitar({ rfc: 'ABC123456789', monto: 5000 });

    // Then
    expect(apiMock.solicitar).toHaveBeenCalledWith({ rfc: 'ABC123456789', monto: 5000 }, undefined);
  });
});
```

### 2. Test Runner Command

Execute TDD checks exclusively via:
```bash
bun run test:scoped --bc=<BC_NAME> --type=<unit|integration|all> --scope=frontend [--coverage]
```
