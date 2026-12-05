---
name: bounded-context-map
description: Mapa de contextos y módulos reales del SistemaEscolar, con su ubicación en backend y frontend.
domain: cross-cutting
---

# Mapa de contextos del SistemaEscolar

El backend organiza los casos de uso por *feature* en `Application/Features/<Contexto>/` y el frontend replica esos contextos por carpetas. Esta tabla es la fuente para el parámetro `--bc` de `bun run test:scoped`.

## Clasificación

1. **Dominio central (piloto del proyecto):**
   - **Reinscripcion:** selección de materias del periodo, validación de cupo, empalmes, créditos y seriación. Agregados: `Inscripcion` (raíz) con `InscripcionDetalle`; `Alumno` con `HistorialAcademico`, `EstadoGeneral` y `TrayectoriaAlumno`.
2. **Subdominios de soporte:**
   - **HistorialAcademico:** kárdex, estado general y detalle de calificaciones.
   - **Horario:** horarios por alumno, docente y grupo.
   - **PeriodoActual:** calificaciones del periodo y alumnos por grupo.
   - **MapaCurricular:** carreras, planes de estudio y mapa curricular.
   - **DatosPersonales:** datos de alumnos y docentes.
   - **Inicio:** resumen de la pantalla inicial por tipo de usuario.
3. **Genérico:**
   - **Auth (IAM):** login JWT, usuario actual (`ICurrentUserService`) y roles `Alumno`, `Docente`, `Gestion`.

## Ubicación por capa

| Contexto (`--bc`) | Application | Controller (WebApi) | Frontend |
| :--- | :--- | :--- | :--- |
| `Reinscripcion` | `Features/Reinscripcion` | `ReinscripcionController` | _(sin pantalla todavía)_ |
| `HistorialAcademico` | `Features/HistorialAcademico` | `HistorialAcademicoController` | `features/*/historial-academico`, `core/services/historial-academico` |
| `Horario` | `Features/Horario` | `HorarioController` | `features/*/horario`, `core/services/horario` |
| `PeriodoActual` | `Features/PeriodoActual` | `PeriodoActualController` | `features/*/calificaciones`, `core/services/periodo-actual` |
| `MapaCurricular` | `Features/MapaCurricular` | `MapaCurricularController` | `features/common/mapa-curricular`, `core/services/mapa-curricular` |
| `DatosPersonales` | `Features/DatosPersonales` | `DatosPersonalesController` | `features/*/datos-personales`, `core/services/datos-personales` |
| `Inicio` | `Features/Inicio` | `InicioController` | `features/*/inicio`, `core/services/inicio` |
| `Auth` | `Features/Auth` + proyecto `Identity` | `AuthController` | `features/login`, `core/services/auth` |

## Reglas de comunicación entre contextos

- Los contextos comparten el mismo `ApplicationDbContext` y las mismas entidades de `Domain`. Un caso de uso **no** invoca handlers de otro contexto: reutiliza entidades, especificaciones o repositorios.
- Las lecturas complejas usan vistas SQL mapeadas como entidades sin llave (`Persistence/Views`, `ToView(...)`).
