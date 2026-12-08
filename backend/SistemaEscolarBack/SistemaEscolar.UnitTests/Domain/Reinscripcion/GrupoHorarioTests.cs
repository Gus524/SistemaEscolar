using Domain.Entities;
using FluentAssertions;

namespace SistemaEscolar.UnitTests.Domain.Reinscripcion;

public class GrupoHorarioTests
{
    [Fact]
    public void TieneCupoDisponible_DisponiblesNulo_DebeRetornarFalse()
    {
        var grupo = new GrupoHorario
        {
            NoMateria = "C101",
            Disponibles = null
        };

        var resultado = grupo.TieneCupoDisponible();

        resultado.Should().BeFalse();
    }

    [Theory]
    [InlineData(0)]
    [InlineData(-1)]
    [InlineData(-5)]
    public void TieneCupoDisponible_DisponiblesCeroONegativo_DebeRetornarFalse(int disponibles)
    {
        var grupo = new GrupoHorario
        {
            NoMateria = "C101",
            Disponibles = disponibles
        };

        var resultado = grupo.TieneCupoDisponible();

        resultado.Should().BeFalse();
    }

    [Theory]
    [InlineData(1)]
    [InlineData(5)]
    [InlineData(30)]
    public void TieneCupoDisponible_DisponiblesUnoOMayor_DebeRetornarTrue(int disponibles)
    {
        var grupo = new GrupoHorario
        {
            NoMateria = "C101",
            Disponibles = disponibles
        };

        var resultado = grupo.TieneCupoDisponible();

        resultado.Should().BeTrue();
    }
}
