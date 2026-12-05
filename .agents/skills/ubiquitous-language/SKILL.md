---
name: ubiquitous-language
description: Glosario canónico del SistemaEscolar (matriculación, reinscripción y asignación académica) y reglas de nombrado en español. Úsala cuando nombres entidades, value objects, comandos, queries, DTOs, servicios Angular o modelos de frontend, o cuando escribas intent.md.
---

# Lenguaje Ubicuo del SistemaEscolar

Vocabulario compartido entre el área de control escolar y el equipo de ingeniería. Cada término se escribe igual en el código (C# y TypeScript), en las pruebas y en `intent.md`.

## Cuándo usar esta skill

- Al nombrar entidades, value objects, comandos/queries de MediatR, handlers, DTOs o especificaciones.
- Al nombrar modelos, facades, servicios API y componentes del frontend.
- Al redactar invariantes y criterios de aceptación en `intent.md` (Fase 1).

## Cómo usarla

### 1. Reglas de nombrado

1. **Conceptos de negocio en español, tal como aparecen en el glosario:** `Alumno`, `Inscripcion`, `GrupoHorario`, `HorarioTemporal`.
2. **Métodos de dominio con verbos en español:** `AgregarMateria`, `PuedeInscribirMateria`, `ComprobarEmpalme`, `CrearDetalle`. No uses `Create`, `Add`, `Validate` en el dominio.
3. **Infraestructura con su nombre técnico estándar en inglés:** `DbContext`, `IRepositoryAsync<T>`, `Specification`, `Handler`, `Controller`, `Interceptor`.
4. **Identificadores del modelo heredado se respetan** aunque estén abreviados (`NoBoleta`, `AbrCarr`, `IdPlan`, `NoMateria`). No los renombres en una tarea que no lo pida: el esquema MySQL, las vistas y los triggers dependen de ellos.

### 2. Glosario del dominio

| Término | En el código | Significado |
| :--- | :--- | :--- |
| **Institución / Plantel** | `Institucion` (`IdInst`) | Escuela que usa la plataforma. Es el *tenant* del esquema multi-tenant (ver `/.agents/knowledge/active-tenants.md`). |
| **Carrera** | `Carrera` (`AbrCarr`) | Programa académico de una institución. |
| **Plan de estudios** | `PlanEstudios` (`IdPlan`) | Versión del programa de una carrera. |
| **Mapa curricular** | `MapaCurricular` | Materias de un plan por semestre, con sus `Creditos`. |
| **Materia** | `Materia` / `NoMateria` | Asignatura del mapa curricular. |
| **Alumno** | `Alumno` (`NoBoleta`) | Estudiante. La boleta es su identificador y su usuario. |
| **Docente** | `Docente` (`Rfc`) | Profesor que imparte grupos. |
| **Gestión** | `Gestion` | Personal de control escolar. |
| **Periodo escolar** | `PeriodoEscolar` (`IdPeriodo`, `Activo`) | Ciclo lectivo. Solo uno está activo. |
| **Grupo** | `Grupo` (`Semestre`, `AbrCarr`, `Turno`, `NoGrupo`) | Grupo de un semestre y turno en un periodo. |
| **Grupo-horario** | `GrupoHorario` | Una materia impartida en un grupo, con horario por día y su cupo. |
| **Cupo** | `Cupo`, `Disponibles`, `Sobrecupo`, `Inscritos` | Lugares totales, libres, extra permitidos y ocupados de un `GrupoHorario`. |
| **Inscripción** | `Inscripcion` | Carga académica de un alumno en un periodo. Raíz del agregado de reinscripción. |
| **Detalle de inscripción** | `InscripcionDetalle` | Una materia inscrita, con sus calificaciones parciales y final. |
| **Reinscripción** | `Features/Reinscripcion` | Proceso por el que el alumno elige sus materias del periodo. |
| **Historial académico** | `HistorialAcademico` (`Promedio`, `UltimoSemestre`) | Situación del alumno en un plan. |
| **Estado general** | `EstadoGeneral.Estado` | Situación de cada materia del plan para el alumno (p. ej. `NO CURSADA`, `REPROBADA`). |
| **Trayectoria** | `TrayectoriaAlumno` (`CredPermitidos`, `CredObtenidos`, `CredFaltantes`) | Avance en créditos y periodos. |
| **Horario temporal** | `HorarioTemporal` / `HorarioBloque` (value objects) | Bloques de horario de un grupo; detectan **empalmes**. |
| **Empalme** | `ComprobarEmpalme` | Dos bloques el mismo día con horas que se traslapan. |
| **ETS** | `Ets` / `AlumnoEts` | Examen a título de suficiencia. |
| **Trámite** | `Tramite` | Solicitud administrativa de un alumno. |
| **Seriación** | Regla de semestres en `Alumno.PuedeInscribirMateria` | Restricción de qué materias puede inscribir un alumno según su avance. |

### 3. Ejemplos

```csharp
// ✅ Correcto: concepto y verbo de dominio en español
inscripcion.AgregarMateria(nuevoDetalle, HorarioTemporal.FromGrupoHorarioEntity(grupo));

// ❌ Incorrecto: inglés en el dominio
enrollment.AddSubject(detail, schedule);
```
