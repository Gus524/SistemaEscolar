# Contexto podado: cupo-nulo-reinscripcion

- **Semillas:** `backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs`, `backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarReinscripcion/ValidarReinscripcionCommandHandler.cs`
- **Presupuesto:** 8000 tokens · **Seleccionado:** 16 archivos, 8000 tokens de 57390 del alcance (−86.1 %)
- **Método:** grafo de dependencias por símbolos + PageRank personalizado (d = 0.85)

| # | Archivo | PageRank | Tokens |
|---|---|---|---|
| 1 | `backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs` (semilla) | 0.1066 | 355 |
| 2 | `backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarReinscripcion/ValidarReinscripcionCommandHandler.cs` (semilla) | 0.1006 | 734 |
| 3 | `backend/SistemaEscolarBack/Persistence/Contexts/ApplicationDbContext.cs` | 0.0316 | 879 |
| 4 | `backend/SistemaEscolarBack/Application/Wrapper/Response.cs` | 0.0244 | 528 |
| 5 | `backend/SistemaEscolarBack/Domain/Entities/HistorialAcademico.cs` | 0.0222 | 271 |
| 6 | `backend/SistemaEscolarBack/Domain/Entities/Grupo.cs` | 0.0206 | 147 |
| 7 | `backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarNuevaMateria/ValidarNuevaMateriaCommandHandler.cs` | 0.0203 | 710 |
| 8 | `backend/SistemaEscolarBack/Domain/ValueObjects/HorarioTemporal.cs` | 0.0202 | 592 |
| 9 | `backend/SistemaEscolarBack/Domain/Entities/Inscripcion.cs` | 0.0195 | 527 |
| 10 | `backend/SistemaEscolarBack/Domain/Entities/MapaCurricular.cs` | 0.0188 | 213 |
| 11 | `backend/SistemaEscolarBack/Domain/Entities/InscripcionDetalle.cs` | 0.0176 | 385 |
| 12 | `backend/SistemaEscolarBack/Domain/Entities/Alumno.cs` | 0.0160 | 630 |
| 13 | `backend/SistemaEscolarBack/Persistence/Mappers/GeneralProfile.cs` | 0.0146 | 1189 |
| 14 | `backend/SistemaEscolarBack/Persistence/Repository/ReinscripcionRepository.cs` | 0.0136 | 682 |
| 15 | `backend/SistemaEscolarBack/Application/Interfaces/IReinscripcionRepository.cs` | 0.0128 | 137 |
| 16 | `backend/SistemaEscolarBack/Domain/Enums/EstadoHistorial.cs` | 0.0009 | 21 |

## Instrucciones para los agentes

Lee primero estos archivos, en este orden. Si necesitas abrir otro, justifícalo en tu reporte: la telemetría registra las lecturas fuera de esta lista.
