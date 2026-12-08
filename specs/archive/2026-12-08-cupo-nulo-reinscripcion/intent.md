# Intent: cupo-nulo-reinscripcion

## 1. Objetivo y Alcance
Evitar que el proceso de reinscripción acepte un `GrupoHorario` con cupo nulo (`Disponibles == null`) o agotado (`Disponibles < 1`), encapsulando la regla de disponibilidad en el dominio (`GrupoHorario`) para que los handlers de aplicación únicamente la invoquen y traduzcan el rechazo a `ApiException`.

Archivos impactados:
- `backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs`
- `backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarReinscripcion/ValidarReinscripcionCommandHandler.cs`
- `backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarNuevaMateria/ValidarNuevaMateriaCommandHandler.cs`

## 2. Invariantes y Reglas de Negocio
- **Regla en `GrupoHorario` (Dominio):** Un `GrupoHorario` solo tiene cupo disponible cuando `Disponibles` tiene un valor entero mayor o igual a `1`. Si `Disponibles` es `null`, `0` o negativo, debe considerarse **sin cupo disponible**.
- **Invocación en `ValidarReinscripcionCommandHandler` (Aplicación):** Al validar cada `GrupoHorario` propuesto, el handler invoca la regla de dominio de `GrupoHorario`; si no tiene cupo disponible, lanza `ApiException` (HTTP 400) sin agregar la materia a `Inscripcion` ni persistir cambios.
- **Invocación en `ValidarNuevaMateriaCommandHandler` (Aplicación):** El handler mapea `HorariosValidacionDto` a `GrupoHorario` e invoca la misma regla de dominio de `GrupoHorario`; si no tiene cupo disponible, lanza `ApiException` (HTTP 400) antes de continuar con validaciones académicas o de empalme.
- **Preservación de contratos:** No se modifican las firmas públicas de `ValidarReinscripcionCommand`, `ValidarNuevaMateriaCommand`, `ReinscripcionController` ni los tipos de `Response<T>`.

## 3. Contratos de Frontera
En `Domain.Entities.GrupoHorario`:
```csharp
public bool TieneCupoDisponible();
```

## 4. Skills Aplicables
- `ddd-technical-patterns`
- `cqrs-application-handlers`
- `hexagonal-clean-architecture`
- `dotnet-testing-strategy`
- `ubiquitous-language`

## 5. Criterios de Aceptación
- [ ] `GrupoHorario.TieneCupoDisponible()` retorna `false` cuando `Disponibles` es `null`.
- [ ] `GrupoHorario.TieneCupoDisponible()` retorna `false` cuando `Disponibles` es `0` o menor que `0`.
- [ ] `GrupoHorario.TieneCupoDisponible()` retorna `true` cuando `Disponibles` es `1` o mayor.
- [ ] `ValidarReinscripcionCommandHandler` rechaza con `ApiException` cualquier grupo cuyo `Disponibles` sea `null` o `< 1`, invocando `GrupoHorario.TieneCupoDisponible()`.
- [ ] `ValidarNuevaMateriaCommandHandler` rechaza con `ApiException` cualquier grupo cuyo `Disponibles` sea `null` o `< 1`, invocando `GrupoHorario.TieneCupoDisponible()`.
- [ ] Todas las pruebas acotadas (`bun run test:scoped --bc=Reinscripcion`) y verificaciones de arquitectura de Fase 3 pasan en verde.
