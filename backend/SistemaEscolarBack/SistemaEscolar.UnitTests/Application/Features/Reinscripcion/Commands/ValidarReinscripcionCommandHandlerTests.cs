using Application.DTOs.Reinscripcion;
using Application.Exceptions;
using Application.Features.Reinscripcion.Commands.ValidarReinscripcion;
using Application.Interfaces;
using Ardalis.Specification;
using Domain.Entities;
using FluentAssertions;
using Moq;

namespace SistemaEscolar.UnitTests.Application.Features.Reinscripcion.Commands;

public class ValidarReinscripcionCommandHandlerTests
{
    private const long Boleta = 2023640001;

    private readonly Mock<ICurrentUserService> _currentUserServiceMock;
    private readonly Mock<IReinscripcionRepository> _reinscripcionRepositoryMock;
    private readonly Mock<IGrupoIdentificadorGenerator> _identificadorGeneratorMock;
    private readonly Mock<IRepositoryAsync<Inscripcion>> _inscripcionRepositoryMock;
    private readonly Mock<IReadRepositoryAsync<Alumno>> _alumnoRepositoryMock;
    private readonly ValidarReinscripcionCommandHandler _handler;

    public ValidarReinscripcionCommandHandlerTests()
    {
        _currentUserServiceMock = new Mock<ICurrentUserService>();
        _reinscripcionRepositoryMock = new Mock<IReinscripcionRepository>();
        _identificadorGeneratorMock = new Mock<IGrupoIdentificadorGenerator>();
        _inscripcionRepositoryMock = new Mock<IRepositoryAsync<Inscripcion>>();
        _alumnoRepositoryMock = new Mock<IReadRepositoryAsync<Alumno>>();

        _currentUserServiceMock.Setup(x => x.UserName).Returns(Boleta.ToString());

        _handler = new ValidarReinscripcionCommandHandler(
            _currentUserServiceMock.Object,
            _reinscripcionRepositoryMock.Object,
            _identificadorGeneratorMock.Object,
            _inscripcionRepositoryMock.Object,
            _alumnoRepositoryMock.Object,
            ReinscripcionTestMother.CrearMapper()
        );
    }

    [Theory]
    [InlineData(null)]
    [InlineData(0)]
    [InlineData(-1)]
    public async Task Handle_GrupoSinCupoDisponible_DebeLanzarApiExceptionSinAgregarNiPersistir(int? disponibles)
    {
        var alumno = ReinscripcionTestMother.CrearAlumnoValido(Boleta, noMaterias: "C101");
        var inscripcion = ReinscripcionTestMother.CrearInscripcionVacia(Boleta);
        var identificador = ReinscripcionTestMother.CrearIdentificador("C101");
        var horarioDto = ReinscripcionTestMother.CrearHorarioValidacionDto(disponibles, "C101");

        ConfigurarMocks(alumno, inscripcion, [horarioDto]);

        var command = new ValidarReinscripcionCommand([identificador]);

        Func<Task> act = async () => await _handler.Handle(command, CancellationToken.None);

        await act.Should().ThrowAsync<ApiException>();
        inscripcion.InscripcionDetalle.Should().BeEmpty();
        _inscripcionRepositoryMock.Verify(
            x => x.UpdateAsync(It.IsAny<Inscripcion>(), It.IsAny<CancellationToken>()),
            Times.Never);
        _inscripcionRepositoryMock.Verify(
            x => x.SaveChangesAsync(It.IsAny<CancellationToken>()),
            Times.Never);
    }

    [Fact]
    public async Task Handle_SegundoGrupoConCupoNulo_DebeLanzarApiExceptionSinPersistir()
    {
        var alumno = ReinscripcionTestMother.CrearAlumnoValido(Boleta, noMaterias: ["C101", "C102"]);
        var inscripcion = ReinscripcionTestMother.CrearInscripcionVacia(Boleta);
        var identificadores = new List<IdentificadorGrupoHorario>
        {
            ReinscripcionTestMother.CrearIdentificador("C101", noGrupo: 1),
            ReinscripcionTestMother.CrearIdentificador("C102", noGrupo: 2)
        };
        var horariosDto = new List<HorariosValidacionDto>
        {
            ReinscripcionTestMother.CrearHorarioValidacionDto(5, "C101", noGrupo: 1, lunI: new TimeOnly(8, 0), lunF: new TimeOnly(9, 30)),
            ReinscripcionTestMother.CrearHorarioValidacionDto(null, "C102", noGrupo: 2, lunI: new TimeOnly(10, 0), lunF: new TimeOnly(11, 30))
        };

        ConfigurarMocks(alumno, inscripcion, horariosDto);

        var command = new ValidarReinscripcionCommand(identificadores);

        Func<Task> act = async () => await _handler.Handle(command, CancellationToken.None);

        await act.Should().ThrowAsync<ApiException>();
        _inscripcionRepositoryMock.Verify(
            x => x.UpdateAsync(It.IsAny<Inscripcion>(), It.IsAny<CancellationToken>()),
            Times.Never);
        _inscripcionRepositoryMock.Verify(
            x => x.SaveChangesAsync(It.IsAny<CancellationToken>()),
            Times.Never);
    }

    [Fact]
    public async Task Handle_GrupoConCupoDisponible_DebeAgregarMateriaYPersistir()
    {
        var alumno = ReinscripcionTestMother.CrearAlumnoValido(Boleta, noMaterias: "C101");
        var inscripcion = ReinscripcionTestMother.CrearInscripcionVacia(Boleta);
        var identificador = ReinscripcionTestMother.CrearIdentificador("C101");
        var horarioDto = ReinscripcionTestMother.CrearHorarioValidacionDto(1, "C101");

        ConfigurarMocks(alumno, inscripcion, [horarioDto]);

        var command = new ValidarReinscripcionCommand([identificador]);

        var resultado = await _handler.Handle(command, CancellationToken.None);

        resultado.Succeeded.Should().BeTrue();
        resultado.Data.Should().BeTrue();
        inscripcion.InscripcionDetalle.Should().HaveCount(1);
        _inscripcionRepositoryMock.Verify(
            x => x.UpdateAsync(inscripcion, It.IsAny<CancellationToken>()),
            Times.Once);
        _inscripcionRepositoryMock.Verify(
            x => x.SaveChangesAsync(It.IsAny<CancellationToken>()),
            Times.Once);
    }

    private void ConfigurarMocks(Alumno alumno, Inscripcion inscripcion, List<HorariosValidacionDto> horariosDto)
    {
        _alumnoRepositoryMock
            .Setup(x => x.FirstOrDefaultAsync(It.IsAny<ISpecification<Alumno>>(), It.IsAny<CancellationToken>()))
            .ReturnsAsync(alumno);

        _inscripcionRepositoryMock
            .Setup(x => x.FirstOrDefaultAsync(It.IsAny<ISpecification<Inscripcion>>(), It.IsAny<CancellationToken>()))
            .ReturnsAsync(inscripcion);

        _identificadorGeneratorMock
            .Setup(x => x.GetGrupos(It.IsAny<List<IdentificadorGrupoHorario>>()))
            .Returns(horariosDto.Select(h => h.GrupoMateria).ToList());

        _reinscripcionRepositoryMock
            .Setup(x => x.GetHorariosValidacion(It.IsAny<List<string>>()))
            .ReturnsAsync(horariosDto);
    }
}
