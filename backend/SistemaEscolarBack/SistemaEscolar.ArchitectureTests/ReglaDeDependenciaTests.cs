using System.Reflection;
using FluentAssertions;
using NetArchTest.Rules;

namespace SistemaEscolar.ArchitectureTests;

/// <summary>
/// Guardianes deterministas de la Regla de Dependencia de la arquitectura hexagonal.
/// Fallan si un cambio (humano o generado por IA) introduce una dependencia hacia afuera.
/// </summary>
public class ReglaDeDependenciaTests
{
    private static readonly Assembly Dominio = typeof(Domain.Entities.Inscripcion).Assembly;
    private static readonly Assembly Aplicacion = typeof(Application.Wrapper.Response<>).Assembly;
    private static readonly Assembly ApiWeb = typeof(WebApi.Controllers.BaseApiController).Assembly;

    [Fact]
    public void Domain_NoDebeDependerDeOtrasCapasNiFrameworks()
    {
        var resultado = Types.InAssembly(Dominio)
            .ShouldNot()
            .HaveDependencyOnAny(
                "Application", "Persistence", "Identity", "WebApi", "Common",
                "Microsoft.EntityFrameworkCore", "Microsoft.AspNetCore", "MediatR", "AutoMapper", "FluentValidation")
            .GetResult();

        resultado.IsSuccessful.Should().BeTrue(Detalle(resultado));
    }

    [Fact]
    public void Application_NoDebeDependerDeInfraestructuraNiPresentacion()
    {
        var resultado = Types.InAssembly(Aplicacion)
            .ShouldNot()
            .HaveDependencyOnAny("Persistence", "Identity", "WebApi", "Microsoft.EntityFrameworkCore", "Microsoft.AspNetCore")
            .GetResult();

        resultado.IsSuccessful.Should().BeTrue(Detalle(resultado));
    }

    [Fact]
    public void Controllers_SoloDebenHablarConApplication()
    {
        var resultado = Types.InAssembly(ApiWeb)
            .That()
            .ResideInNamespace("WebApi.Controllers")
            .ShouldNot()
            .HaveDependencyOnAny("Persistence", "Identity", "Microsoft.EntityFrameworkCore")
            .GetResult();

        resultado.IsSuccessful.Should().BeTrue(Detalle(resultado));
    }

    private static string Detalle(TestResult resultado) =>
        "tipos que violan la regla: " + string.Join(", ", resultado.FailingTypes?.Select(t => t.FullName) ?? []);
}
