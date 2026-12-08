using Application.DTOs.Reinscripcion;
using Application.Exceptions;
using Application.Features.Reinscripcion.Commands.ValidarNuevaMateria;
using Application.Interfaces;
using Ardalis.Specification;
using Domain.Entities;
using FluentAssertions;
using Moq;

namespace SistemaEscolar.UnitTests.Application.Features.Reinscripcion.Commands;

public class ValidarNuevaMateriaCommandHandlerTests
{
    private const long Boleta = 2023640001;

    private readonly Mock<ICurrentUserService> _currentUserServiceMock;
    private readonly Mock<IReadRepositoryAsync<Alumno>> _alumnoRepositoryMock;
    private readonly Mock<IReinscripcionRepository> _reinscripcionRepositoryMock;
    private readonly Mock<IGrupoIdentificadorGenerator> _identificadorGeneratorMock;
    private readonly ValidarNuevaMateriaCommandHandler _handler;

    public ValidarNuevaMateriaCommandHandlerTests()
    {
        _currentUserServiceMock = new Mock<ICurrentUserService>();
        _alumnoRepositoryMock = new Mock<IReadRepositoryAsync<Alumno>>();
        _reinscripcionRepositoryMock = new Mock<IReinscripcionRepository>();
        _identificadorGeneratorMock = new Mock<IGrupoIdentificadorGenerator>();

        _currentUserServiceMock.Setup(x => x.UserName).Returns(Boleta.ToString());

        _handler = new ValidarNuevaMateriaCommandHandler(
            ReinscripcionTestMother.CrearMapper(),
            _currentUserServiceMock.Object,
            _alumnoRepositoryMock.Object,
            _reinscripcionRepositoryMock.Object,
            _identificadorGeneratorMock.Object
        );
    }

    [Theory]
    [InlineData(null)]
    [InlineData(0)]
    [InlineData(-1)]
    public async Task Handle_GrupoSinCupoDisponible_DebeLanzarApiExceptionAntesDeValidarAlumno(int? disponibles)
    {
        var alumno = ReinscripcionTestMother.CrearAlumnoValido(Boleta, noMaterias: "C101");
        var nuevaMateria = ReinscripcionTestMother.CrearIdentificador("C101");
        var grupoDto = ReinscripcionTestMother.CrearHorarioValidacionDto(disponibles, "C101");

        _identificadorGeneratorMock
            .Setup(x => x.GetGrupoMateria(nuevaMateria))
            .Returns(grupoDto.GrupoMateria);

        _reinscripcionRepositoryMock
            .Setup(x => x.GetNuevoHorarioValidacion(grupoDto.GrupoMateria))
            .ReturnsAsync(grupoDto);

        _alumnoRepositoryMock
            .Setup(x => x.FirstOrDefaultAsync(It.IsAny<ISpecification<Alumno>>(), It.IsAny<CancellationToken>()))
            .ReturnsAsync(alumno);

        var command = new ValidarNuevaMateriaCommand(null, nuevaMateria);

        Func<Task> act = async () => await _handler.Handle(command, CancellationToken.None);

        await act.Should().ThrowAsync<ApiException>();
        _alumnoRepositoryMock.Verify(
            x => x.FirstOrDefaultAsync(It.IsAny<ISpecification<Alumno>>(), It.IsAny<CancellationToken>()),
            Times.Never);
    }

    [Fact]
    public async Task Handle_GrupoConCupoDisponibleYHorarioActualNulo_DebeRetornarSuccess()
    {
        var alumno = ReinscripcionTestMother.CrearAlumnoValido(Boleta, noMaterias: "C101");
        var nuevaMateria = ReinscripcionTestMother.CrearIdentificador("C101");
        var grupoDto = ReinscripcionTestMother.CrearHorarioValidacionDto(1, "C101");

        _identificadorGeneratorMock
            .Setup(x => x.GetGrupoMateria(nuevaMateria))
            .Returns(grupoDto.GrupoMateria);

        _reinscripcionRepositoryMock
            .Setup(x => x.GetNuevoHorarioValidacion(grupoDto.GrupoMateria))
            .ReturnsAsync(grupoDto);

        _alumnoRepositoryMock
            .Setup(x => x.FirstOrDefaultAsync(It.IsAny<ISpecification<Alumno>>(), It.IsAny<CancellationToken>()))
            .ReturnsAsync(alumno);

        var command = new ValidarNuevaMateriaCommand(null, nuevaMateria);

        var resultado = await _handler.Handle(command, CancellationToken.None);

        resultado.Succeeded.Should().BeTrue();
    }
}
