using System.Text.RegularExpressions;
using System.Xml.Linq;
using FluentAssertions;

namespace SistemaEscolar.ArchitectureTests;

/// <summary>
/// Verificaciones sobre el código fuente y los proyectos: complementan a NetArchTest,
/// que solo ve los tipos compilados.
/// </summary>
public class ReferenciasYPersistenciaTests
{
    private static readonly string RaizBackend = BuscarRaizBackend();

    [Theory]
    [InlineData("Domain/Domain.csproj")]
    [InlineData("Application/Application.csproj", "Domain")]
    public void Proyecto_SoloReferenciaCapasInteriores(string proyecto, params string[] permitidos)
    {
        var referencias = XDocument.Load(Path.Combine(RaizBackend, proyecto))
            .Descendants("ProjectReference")
            .Select(r => Path.GetFileNameWithoutExtension(r.Attribute("Include")!.Value.Replace('\\', '/')))
            .ToList();

        referencias.Should().BeSubsetOf(permitidos, $"{proyecto} solo puede referenciar capas más internas");
    }

    [Fact]
    public void NingunArchivo_DebeDesactivarFiltrosGlobalesDeConsulta()
    {
        var infractores = Directory
            .EnumerateFiles(RaizBackend, "*.cs", SearchOption.AllDirectories)
            .Where(f => !EsGenerado(f) && !f.Contains("SistemaEscolar.ArchitectureTests"))
            .Where(f => Regex.IsMatch(File.ReadAllText(f), @"\.IgnoreQueryFilters\s*\("))
            .Select(f => Path.GetRelativePath(RaizBackend, f))
            .ToList();

        infractores.Should().BeEmpty("IgnoreQueryFilters() desactiva el aislamiento por institución (tenant-isolation-policy)");
    }

    private static bool EsGenerado(string ruta) =>
        ruta.Contains($"{Path.DirectorySeparatorChar}bin{Path.DirectorySeparatorChar}") ||
        ruta.Contains($"{Path.DirectorySeparatorChar}obj{Path.DirectorySeparatorChar}");

    private static string BuscarRaizBackend()
    {
        var directorio = new DirectoryInfo(AppContext.BaseDirectory);
        while (directorio is not null && !File.Exists(Path.Combine(directorio.FullName, "SistemaEscolarBack.sln")))
            directorio = directorio.Parent;
        return directorio?.FullName ?? throw new InvalidOperationException("No se encontró SistemaEscolarBack.sln.");
    }
}
