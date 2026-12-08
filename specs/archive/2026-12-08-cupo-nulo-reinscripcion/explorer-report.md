## SUMMARY
El módulo `Reinscripcion` gestiona la consulta de materias ofertadas, validación previa de materias individuales y registro definitivo del horario en `Inscripcion`.
Contratos públicos clave: `ValidarReinscripcionCommand` (`Response<bool>`), `ValidarNuevaMateriaCommand` (`Response<Unit>`) y `GetMateriasReinscripcionCurrentQuery` (`Response<InfoReinscripcionAlumnoDto>`), expuestos en `ReinscripcionController`.
La validación de cupo depende de `GrupoHorario.Disponibles` (`int?`) y `HorariosValidacionDto.Disponibles` (`int?`), alimentados desde la vista `GetHorariosValidacion` vía `IReinscripcionRepository`.
Actualmente, la comparación `Disponibles < 1` deja pasar registros con `Disponibles == null` porque en C# `null < 1` evalúa a `false`.

## TELEMETRY
- **Archivos a tocar:** 2 a 3 archivos de producción (+ pruebas unitarias/aplicación)
- **Capas afectadas:** Application, Domain (opcional si se encapsula regla en `GrupoHorario`)
- **Contexto:** Reinscripcion
- **Cambios que rompen contrato:** No
- **Delta estimado de líneas:** 10–35 (sin contar pruebas)

## DETAIL

### 1. Archivos leídos fuera de `specs/cupo-nulo-reinscripcion/context.md` (por referencia concreta)
- `backend/SistemaEscolarBack/Application/DTOs/Reinscripcion/HorariosValidacionDto.cs`: referenciado por `IReinscripcionRepository.cs:12-13` y `ValidarNuevaMateriaCommandHandler.cs:28-33`.
- `backend/SistemaEscolarBack/Application/DTOs/Reinscripcion/GrupoActivoDto.cs` y `MateriasDisponiblesDto.cs`: referenciados por `IReinscripcionRepository.cs:7-10`.
- `backend/SistemaEscolarBack/Persistence/Views/GetHorariosValidacion.cs` y `GetMateriasReinscripcion.cs`: referenciados por `ReinscripcionRepository.cs:16,59,70` y `ApplicationDbContext.cs:101-102`.
- `backend/SistemaEscolarBack/Application/Mappers/GeneralProfile.cs`: referenciado por `ValidarReinscripcionCommandHandler.cs:42` y `ValidarNuevaMateriaCommandHandler.cs:52,55` (`mapper.Map<...>`).
- `backend/SistemaEscolarBack/Application/Specifications/Reinscripcion/InscripcionAgregateBoletaSpecification.cs`: referenciado por `ValidarReinscripcionCommandHandler.cs:32`.
- `backend/SistemaEscolarBack/WebApi/Controllers/v1/ReinscripcionController.cs`: verificado para confirmar todos los endpoints/handlers existentes en el contexto `Reinscripcion`.
- `backend/SistemaEscolarBack/Application/Features/Reinscripcion/Queries/GetMateriasReinscripcionCurrent/GetMateriasReinscripcionCurrentQueryHandler.cs` (y su Query), `ValidarReinscripcionCommand.cs`, `ValidarReinscripcionCommandValidator.cs`, `ValidarNuevaMateriaCommand.cs`: verificados para revisar todas las rutas de `Reinscripcion`.
- `backend/SistemaEscolarBack/Application/DTOs/Reinscripcion/IdentificadorGrupoHorario.cs`, `Application/Interfaces/IGrupoIdentificadorGenerator.cs`, `Application/Services/GrupoIdentificadorGenerator.cs` y `Application/Exceptions/ApiExceptions.cs`: referenciados por ambos command handlers.

### 2. Modelado actual de `Disponibles` / cupo
- **`GrupoHorario`** (`backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs:21-27`): modela `Cupo`, `Disponibles`, `Sobrecupo` e `Inscritos` como enteros anulables (`int?`). Es una entidad sin métodos de dominio ni invariantes sobre cupo.
- **`Inscripcion`** (`backend/SistemaEscolarBack/Domain/Entities/Inscripcion.cs:6-43`): agregado raíz con `NoBoleta`, `IdPeriodo`, `IdPlan`, `FechaInscripcion` y `_inscripcionDetalle`. Su método `AgregarMateria(InscripcionDetalle, HorarioTemporal)` (`Inscripcion.cs:17-37`) únicamente valida materia duplicada (`Inscripcion.cs:19-22`) y empalme horario vía `HorarioTemporal.ComprobarEmpalme` (`Inscripcion.cs:24-34`). No modela ni recibe información de cupo ni `Disponibles`.
- **`InscripcionDetalle`** (`backend/SistemaEscolarBack/Domain/Entities/InscripcionDetalle.cs:6-64`): modela la clave compuesta alumno-grupo-materia (`NoBoleta`, `Semestre`, `AbrCarr`, `Turno`, `NoGrupo`, `IdPeriodo`, `NoMateria`, `IdPlan`), calificaciones, navegaciones a `GrupoHorario` e `Inscripcion` y `[NotMapped] HorarioTemporal?`. No contiene propiedades ni validaciones de cupo.
- **Vistas, DTOs y mapeo**:
  - `GetHorariosValidacion` (`Persistence/Views/GetHorariosValidacion.cs:13-15`) define `Cupo`, `Disponibles` y `Sobrecupo` como `int?`.
  - `HorariosValidacionDto` (`Application/DTOs/Reinscripcion/HorariosValidacionDto.cs:13-16`) define `Cupo`, `Disponibles`, `Sobrecupo` e `Inscritos` como `int?`.
  - `Application/Mappers/GeneralProfile.cs:13` mapea `HorariosValidacionDto` → `GrupoHorario` de forma directa, propagando `Disponibles = null` al objeto de dominio.
  - `GetMateriasReinscripcion` (`Persistence/Views/GetMateriasReinscripcion.cs:15-16`) define `Cupo` y `Disponibles` como `int` (no anulables), y `MateriasDisponiblesDto` (`Application/DTOs/Reinscripcion/MateriasDisponiblesDto.cs:6-8`) define `Total`, `Inscritos` y `Disponibles` como `int`.
  - `GrupoActivoDto` (`Application/DTOs/Reinscripcion/GrupoActivoDto.cs:13`) define `Disponibles` como `int` (no anulable).

### 3. Flujo de validación de cupo en `Reinscripcion`
- **`ValidarReinscripcionCommandHandler`** (`Application/Features/Reinscripcion/Commands/ValidarReinscripcion/ValidarReinscripcionCommandHandler.cs:22-63`):
  1. Obtiene la boleta de `ICurrentUserService` (`:24-25`), carga `Alumno` (`:27-29`) e `Inscripcion` (`:31-34`).
  2. Consulta la vista `GetHorariosValidacion` vía `reinscripcionRepository.GetHorariosValidacion(...)` (`:36-37`, implementación en `ReinscripcionRepository.cs:57-66`).
  3. Valida créditos totales (`:39-40`).
  4. Mapea `horariosDto` a `List<GrupoHorario>` (`:42`).
  5. En el bucle `foreach (var grupo in grupoHorarioPropuesto)` (`:44-57`), valida cupo en `:46-48`:
     `if (grupo.Disponibles < 1) throw new ApiException($"No hay cupo disponible en el grupo: ${grupo.Semestre}${grupo.AbrCarr}{grupo.Turno}{grupo.NoGrupo} con numero de materia: ${grupo.NoMateria}");`
  6. Si pasa, valida reglas académicas (`alumno.PuedeInscribirMateria`, `:50`), crea detalle y agrega materia al agregado `Inscripcion` (`:52-56`), persistiendo cambios (`:59-60`).
- **`ValidarNuevaMateriaCommandHandler`** (`Application/Features/Reinscripcion/Commands/ValidarNuevaMateria/ValidarNuevaMateriaCommandHandler.cs:21-61`):
  1. Obtiene boleta de `ICurrentUserService` (`:23-24`).
  2. Consulta la vista `GetHorariosValidacion` para una materia con `reinscripcionRepository.GetNuevoHorarioValidacion(...)` (`:28-31`, implementación en `ReinscripcionRepository.cs:68-75`).
  3. Valida cupo directamente sobre el DTO (`HorariosValidacionDto`) en `:33-34`:
     `if (grupoSolicitado.Disponibles < 1) throw new ApiException("No hay cupos disponibles para inscribir la materia.");`
  4. Valida trayectoria/reglas académicas (`:36-39`), créditos (`:41-43`) y empalme horario contra `HorarioActual` usando `HorarioTemporal` (`:45-60`).
- **Otros handlers y métodos del contexto `Reinscripcion`**:
  - `GetMateriasReinscripcionCurrentQueryHandler` (`GetMateriasReinscripcionCurrentQueryHandler.cs:16-34`): solo lectura concurrente de `TrayectoriaAlumno` y `GetMateriasDisponibles`; no realiza validación de cupo en C#.
  - `ReinscripcionRepository.GetGrupoActivo` (`Persistence/Repository/ReinscripcionRepository.cs:27-55`): proyecta `GrupoHorario` con `Disponibles = gh.Disponibles ?? 0` (`:51`), normalizando `null` a `0`. No es invocado por los handlers actuales de `ReinscripcionController`.
  - `ValidarReinscripcionCommandValidator` (`ValidarReinscripcionCommandValidator.cs:5-13`): solo valida `RuleFor(a => a.Horario).NotEmpty()`.

### 4. Casos borde, deuda técnica y riesgos
- **Bug de operador relacional con `null` (lifted comparison):** tanto en `ValidarReinscripcionCommandHandler.cs:46` (`grupo.Disponibles < 1`) como en `ValidarNuevaMateriaCommandHandler.cs:33` (`grupoSolicitado.Disponibles < 1`), si `Disponibles` es `null` la expresión evalúa a `false`. Un grupo sin valor de disponibilidad configurado (`null`) evita la excepción y permite inscribir/validar la materia.
- **Inconsistencia en el mensaje de error:** `ValidarReinscripcionCommandHandler.cs:48` contiene `$` literales antes de las interpolaciones (`${grupo.Semestre}${grupo.AbrCarr}...` y `${grupo.NoMateria}`).
- **Validación duplicada y fuera de entidad:** la comprobación de cupo está duplicada en dos handlers (una sobre `GrupoHorario` y otra sobre `HorariosValidacionDto`) en lugar de existir una regla única reutilizable (por ejemplo en `GrupoHorario` o un método explícito).
- **Grupos inexistentes silenciosos en `ValidarReinscripcionCommandHandler`:** si `request.Horario` contiene un identificador que no devuelve fila en `GetHorariosValidacion` (`:36-37`), `horariosDto` tendrá menos elementos y el bucle (`:44`) no detectará el grupo faltante (a diferencia de `ValidarNuevaMateriaCommandHandler.cs:31` que lanza `KeyNotFoundException`).
- **Inscripción existente y concurrencia/decremento de cupo:** `ValidarReinscripcionCommandHandler` no decrementa `GrupoHorario.Disponibles` ni incrementa `Inscritos` en EF Core (solo persiste `Inscripcion` en `:59-60`), dependiendo de triggers o vistas en SQL Server. Asimismo, `ValidarReinscripcionCommandHandler` no limpia ni verifica detalles previos si `InscripcionDetalle` ya tuviera filas cargadas por `InscripcionAgregateBoletaSpecification` (solo `AgregarMateria` arrojaría `InvalidOperationException` si faltó `HorarioTemporal` en detalles ya existentes, `Inscripcion.cs:26-28`).
- **Riesgo del cambio:** Si existen registros históricos o de prueba en `GrupoHorario` con `Disponibles = null` que hoy funcionaban por accidente como "cupo ilimitado", pasarán a ser rechazados con HTTP 400 (`ApiException`) al tratar `null` como sin cupo (`<= 0` o `null`).

### 5. Abstracciones aplicables de `/.agents/knowledge/backend-abstractions-catalog.md`
- **`ApiException`** (`Application/Exceptions/ApiExceptions.cs`): mecanismo estándar para rechazar reglas de negocio violadas (cupo nulo o `< 1`) traducidas a HTTP 400 por `ErrorHandlerMiddleware`.
- **`Response<T>`** (`Application/Wrapper/Response.cs`): contrato de retorno de ambos handlers (`Response<bool>`, `Response<Unit>`).
- **`ErrorHandlerMiddleware`** + **`BaseApiController`**: infraestructura que traduce `ApiException` a HTTP 400 sin cambios adicionales en `ReinscripcionController`.
- **`IReinscripcionRepository`** (`Application/Interfaces/IReinscripcionRepository.cs` → `Persistence/Repository/ReinscripcionRepository.cs`): origen de los datos de `GetHorariosValidacion` usados para validar cupo.
- **AutoMapper `GeneralProfile`** (`Application/Mappers/GeneralProfile.cs:13` y `Persistence/GeneralProfile.cs:85`): cadena de mapeo `GetHorariosValidacion` → `HorariosValidacionDto` → `GrupoHorario`.
- **`ICurrentUserService`**, **`IRepositoryAsync<Inscripcion>` / `IReadRepositoryAsync<Alumno>`**, **Especificaciones** (`InscripcionAgregateBoletaSpecification`, `AlumnoAgregateEstadoTrayectoriaSpecification`) y **`HorarioTemporal`**: piezas ya integradas en el flujo que deben preservarse sin alterar su contrato.
