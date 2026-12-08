using System.Reflection;
using Application.DTOs.Reinscripcion;
using Application.Mappers;
using AutoMapper;
using Domain.Entities;

namespace SistemaEscolar.UnitTests.Application.Features.Reinscripcion.Commands;

internal static class ReinscripcionTestMother
{
    public static IMapper CrearMapper()
    {
        var config = new MapperConfiguration(cfg => cfg.AddProfile<GeneralProfile>());
        return config.CreateMapper();
    }

    public static Alumno CrearAlumnoValido(
        long boleta = 2023640001,
        int idPlan = 1,
        int semestre = 1,
        float credPermitidos = 50f,
        params string[] noMaterias)
    {
        var materias = noMaterias.Length > 0 ? noMaterias : ["C101"];

        var historial = (HistorialAcademico)Activator.CreateInstance(typeof(HistorialAcademico), nonPublic: true)!;
        historial.NoBoleta = boleta;
        historial.IdPlan = idPlan;
        historial.UltimoSemestre = semestre;
        historial.TrayectoriaAlumno = new TrayectoriaAlumno
        {
            NoBoleta = boleta,
            IdPlan = idPlan,
            CredPermitidos = credPermitidos
        };

        var estadoGeneralField = typeof(HistorialAcademico)
            .GetField("_estadoGeneral", BindingFlags.NonPublic | BindingFlags.Instance)!;
        var estadoGeneralList = (List<EstadoGeneral>)estadoGeneralField.GetValue(historial)!;

        foreach (var noMateria in materias)
        {
            estadoGeneralList.Add(new EstadoGeneral
            {
                NoBoleta = boleta,
                AbrCarr = "ISC",
                IdPlan = idPlan,
                Semestre = semestre,
                NoMateria = noMateria,
                Estado = "NO CURSADA"
            });
        }

        var alumno = new Alumno
        {
            NoBoleta = boleta,
            NomAl = "Ana",
            ApAl = "Lopez",
            AmAl = "Perez",
            EmailPAlumno = "ana@test.com",
            Calle = "Av IPN",
            NoExt = "1",
            NoInt = "0",
            Colonia = "Lindavista",
            Delegacion = "GAM",
            Cp = "07738"
        };

        var historialField = typeof(Alumno)
            .GetField("_historialAcademico", BindingFlags.NonPublic | BindingFlags.Instance)!;
        var historialList = (List<HistorialAcademico>)historialField.GetValue(alumno)!;
        historialList.Add(historial);

        return alumno;
    }

    public static Inscripcion CrearInscripcionVacia(
        long boleta = 2023640001,
        int idPlan = 1,
        int idPeriodo = 1)
    {
        var inscripcion = (Inscripcion)Activator.CreateInstance(typeof(Inscripcion), nonPublic: true)!;
        inscripcion.NoBoleta = boleta;
        inscripcion.IdPlan = idPlan;
        inscripcion.IdPeriodo = idPeriodo;
        return inscripcion;
    }

    public static IdentificadorGrupoHorario CrearIdentificador(
        string noMateria = "C101",
        int semestre = 1,
        int idPlan = 1,
        int creditos = 6,
        int noGrupo = 1)
    {
        return new IdentificadorGrupoHorario("ISC", idPlan, semestre, "M", noGrupo, noMateria, creditos);
    }

    public static HorariosValidacionDto CrearHorarioValidacionDto(
        int? disponibles,
        string noMateria = "C101",
        int semestre = 1,
        int idPlan = 1,
        int creditos = 6,
        int noGrupo = 1,
        TimeOnly? lunI = null,
        TimeOnly? lunF = null)
    {
        return new HorariosValidacionDto
        {
            GrupoMateria = $"{semestre}ISC{noGrupo}-{noMateria}",
            Semestre = semestre,
            AbrCarr = "ISC",
            Turno = "M",
            NoGrupo = noGrupo,
            IdPeriodo = 1,
            NoMateria = noMateria,
            IdPlan = idPlan,
            Cupo = 30,
            Disponibles = disponibles,
            Creditos = creditos,
            LunI = lunI ?? new TimeOnly(8, 0),
            LunF = lunF ?? new TimeOnly(9, 30)
        };
    }
}
