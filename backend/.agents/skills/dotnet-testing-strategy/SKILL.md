---
name: dotnet-testing-strategy
description: Estrategia de pruebas del backend real con xUnit, FluentAssertions y Moq, ubicación de pruebas y comando de ejecución acotada. Úsala cuando escribas pruebas en la fase RED o ejecutes pruebas del backend.
---

# Estrategia de pruebas del backend

## Cuándo usar esta skill

- En la Fase 2 (RED), al escribir las pruebas que definen el comportamiento esperado.
- Al decidir qué se prueba con objetos reales y qué con dobles.
- Al ejecutar pruebas del backend.

## Cómo usarla

### 1. Herramientas y ubicación

- **xUnit** (`[Fact]`, `[Theory]` + `[InlineData]`), **FluentAssertions** (`.Should()`), **Moq** (`Mock<T>`).
- Unitarias: `SistemaEscolar.UnitTests/<Capa>/<ruta espejo del código>/`, namespace `SistemaEscolar.UnitTests.<Capa>.<...>`.
  - Dominio: `SistemaEscolar.UnitTests/Domain/<Contexto>/<Entidad>Tests.cs`.
  - Handlers: `SistemaEscolar.UnitTests/Application/Features/<Contexto>/<Commands|Queries>/`.
- Integración: `SistemaEscolar.IntegrationTests/` (WebApplicationFactory + Testcontainers MySQL; necesita Docker).
- Arquitectura: `SistemaEscolar.ArchitectureTests/`.

### 2. Reglas

1. **Dominio sin mocks:** se prueba con objetos reales. Si la entidad solo se construye por reflexión o EF, crea un *object mother* en el proyecto de pruebas.
2. **Handlers:** mocks solo de puertos (`IRepositoryAsync<T>`, `I*Repository`, `ICurrentUserService`).
3. **Nombre:** `Metodo_Escenario_DebeResultado` (p. ej. `AgregarMateria_GrupoSinCupo_DebeLanzarExcepcion`), como las pruebas existentes.
4. **Casos borde obligatorios:** nulos, cero, límites y el caso feliz.
5. **Una prueba por regla del `intent.md`:** cada invariante y criterio de aceptación tiene al menos una prueba.
6. **En fase RED las pruebas fallan por la razón correcta:** la regla no se cumple (falla de aserción) o usa una firma nueva declarada en la sección 3 de `intent.md` que todavía no existe (falla de compilación). Cualquier otro error de compilación no es un RED válido.

### 3. Ejecución

Solo con el script acotado (el hook bloquea `dotnet test` directo):

```bash
bun run test:scoped --bc=<Contexto> --type=unit --scope=backend
```

`--bc` filtra por namespace: `--bc=Reinscripcion` ejecuta las pruebas cuyo nombre completo contiene `.Reinscripcion.`.

### 4. Ejemplo

```csharp
[Theory]
[InlineData(null)]
[InlineData(0)]
public void VerificarCupoDisponible_SinCupo_DebeLanzarExcepcion(int? disponibles)
{
    var grupo = new GrupoHorario { NoMateria = "C101", Disponibles = disponibles };

    var accion = () => grupo.VerificarCupoDisponible();

    accion.Should().Throw<InvalidOperationException>().WithMessage("*cupo*");
}
```
