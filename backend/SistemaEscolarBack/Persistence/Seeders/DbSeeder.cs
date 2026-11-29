using System.Text;
using Application.Interfaces;
using Common.Data;
using Domain.Enums;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using Persistence.Contexts;

namespace Persistence.Seeders;

public class DbSeeder (
    ApplicationDbContext context, 
    ILogger<DbSeeder> logger,
    UserManager<ApplicationUser> userManager, 
    RoleManager<IdentityRole> roleManager
) : IDbSeeder
{
    private const string DefaultPass = "Password123!";

    public async Task InitializeAsync()
    {
        if (!context.Database.IsMySql())
        {
            return;
        }

        const int maxRetries = 15;
        for (var attempt = 1; attempt <= maxRetries; attempt++)
        {
            try
            {
                logger.LogInformation("Applying database migrations (attempt {Attempt}/{MaxRetries})...", attempt, maxRetries);
                await context.Database.MigrateAsync();
                logger.LogInformation("Database migrations applied.");
                await EnsureViewsAsync();
                await EnsureRoutinesAndTriggersAsync();
                await SeedInitialDataAsync();
                return;
            }
            catch (Exception ex) when (attempt < maxRetries)
            {
                logger.LogWarning("Database not ready yet ({Message}). Retrying in 3s...", ex.Message);
                await Task.Delay(TimeSpan.FromSeconds(3));
            }
            catch (Exception ex)
            {
                logger.LogError(ex, "An error occurred seeding the DB.");
                throw;
            }
        }
    }

    private async Task EnsureViewsAsync()
    {
        var assembly = typeof(DbSeeder).Assembly;
        const string viewsPrefix = "Persistence.SqlScripts.Views.";
        const string migrationManagedView = "Persistence.SqlScripts.Views.GetMateriasReinscripcion.sql";

        var viewResources = assembly.GetManifestResourceNames()
            .Where(name => name.StartsWith(viewsPrefix, StringComparison.Ordinal)
                           && name.EndsWith(".sql", StringComparison.Ordinal)
                           && !string.Equals(name, migrationManagedView, StringComparison.Ordinal))
            .OrderBy(name => name, StringComparer.Ordinal)
            .ToList();

        logger.LogInformation("Ensuring {Count} database views...", viewResources.Count);

        foreach (var resourceName in viewResources)
        {
            await using var stream = assembly.GetManifestResourceStream(resourceName)
                ?? throw new FileNotFoundException($"Embedded view script not found: {resourceName}");
            using var reader = new StreamReader(stream);
            var sql = await reader.ReadToEndAsync();
            await context.Database.ExecuteSqlRawAsync(sql);
        }

        logger.LogInformation("Database views ensured.");
    }

    private async Task EnsureRoutinesAndTriggersAsync()
    {
        var assembly = typeof(DbSeeder).Assembly;
        var routineResources = assembly.GetManifestResourceNames()
            .Where(name => name.StartsWith("Persistence.SqlScripts.StoredProcedures.", StringComparison.Ordinal)
                           && name.EndsWith(".sql", StringComparison.Ordinal))
            .OrderBy(name => name, StringComparer.Ordinal);

        var triggerResources = assembly.GetManifestResourceNames()
            .Where(name => name.StartsWith("Persistence.SqlScripts.Triggers.", StringComparison.Ordinal)
                           && name.EndsWith(".sql", StringComparison.Ordinal))
            .OrderBy(name => name, StringComparer.Ordinal);

        var allScripts = routineResources.Concat(triggerResources).ToList();
        logger.LogInformation("Ensuring {Count} stored procedures and triggers...", allScripts.Count);

        foreach (var resourceName in allScripts)
        {
            await using var stream = assembly.GetManifestResourceStream(resourceName)
                ?? throw new FileNotFoundException($"Embedded SQL script not found: {resourceName}");
            using var reader = new StreamReader(stream);
            var sql = await reader.ReadToEndAsync();
            await ExecuteRoutineScriptAsync(sql);
        }

        logger.LogInformation("Stored procedures and triggers ensured.");
    }

    private async Task ExecuteRoutineScriptAsync(string sql)
    {
        var lines = sql.Replace("\r\n", "\n", StringComparison.Ordinal).Split('\n');
        var currentDelimiter = ";";
        var buffer = new StringBuilder();

        foreach (var rawLine in lines)
        {
            var trimmed = rawLine.Trim();
            if (trimmed.StartsWith("DELIMITER ", StringComparison.OrdinalIgnoreCase))
            {
                var nextDelimiter = trimmed["DELIMITER ".Length..].Trim();
                if (!string.IsNullOrEmpty(nextDelimiter))
                {
                    currentDelimiter = nextDelimiter;
                }
                continue;
            }

            buffer.AppendLine(rawLine);

            if (trimmed.EndsWith(currentDelimiter, StringComparison.Ordinal))
            {
                var statement = buffer.ToString().TrimEnd();
                if (currentDelimiter != ";")
                {
                    statement = statement[..^currentDelimiter.Length].Trim();
                }

                if (!string.IsNullOrWhiteSpace(statement))
                {
                    await context.Database.ExecuteSqlRawAsync(statement);
                }

                buffer.Clear();
            }
        }

        var remaining = buffer.ToString().Trim();
        if (!string.IsNullOrWhiteSpace(remaining))
        {
            await context.Database.ExecuteSqlRawAsync(remaining);
        }
    }

    private async Task SeedInitialDataAsync()
    {
        if (await context.PeriodoEscolar.AnyAsync() || await context.Institucion.AnyAsync())
        {
            logger.LogInformation("Database already contains initial data, skipping seed script.");
            return;
        }

        logger.LogInformation("Applying initial seed data script...");

        const string resourceName = "Persistence.SqlScripts.Seeds.seed_data.sql";
        var assembly = typeof(DbSeeder).Assembly;
        await using var stream = assembly.GetManifestResourceStream(resourceName)
            ?? throw new FileNotFoundException($"Embedded seed script not found: {resourceName}");

        using var reader = new StreamReader(stream);
        var sql = await reader.ReadToEndAsync();

        await using var transaction = await context.Database.BeginTransactionAsync();
        await context.Database.ExecuteSqlRawAsync(sql);
        await transaction.CommitAsync();

        logger.LogInformation("Initial seed data applied successfully.");
    }

    public async Task SeedUsersAsync()
    {
        logger.LogInformation("Seeding Identity roles and users...");
        await SeedRolesAsync();
        await SeedAlumnoAsync();
        await SeedDocenteAsync();
        await SeedGestionAsync();
        logger.LogInformation("Identity roles and users seeded successfully.");
    }

    private async Task SeedRolesAsync()
    {
        string[] roleNames = { "Alumno", "Docente", "Gestion" };
        foreach (var role in roleNames)
        {
            var roleExist = await roleManager.RoleExistsAsync(role);
            if (!roleExist)
                await  roleManager.CreateAsync(new IdentityRole(role));
        }
    }

    private async Task SeedAlumnoAsync()
    {
        var alumnos = await context.Alumno.ToListAsync();

        foreach (var alumno in alumnos)
        {
            string userName = alumno.NoBoleta.ToString();
            var existingUser = await userManager.FindByNameAsync(userName);

            if (existingUser == null)
            {
                var newUser = new ApplicationUser
                {
                    UserName = userName,
                    Email = alumno.EmailIAlumno ?? alumno.EmailPAlumno,
                    EmailConfirmed = true,
                    UserType = UserType.Alumno,
                    AlumnoNoBoleta = alumno.NoBoleta
                };
                
                var result = await userManager.CreateAsync(newUser, DefaultPass);
                if (result.Succeeded)
                {
                    await userManager.AddToRoleAsync(newUser, "Alumno");
                }
                else
                {
                    logger.LogError($"Error creating user {userName}: {string.Join(", ", result.Errors.Select(e => e.Description))}");
                }
            }
        }
    }

    private async Task SeedDocenteAsync()
    {
        var docentes = await context.Docente.ToListAsync();
        foreach (var docente in docentes)
        {
            string userName = docente.Rfc;
            var existingUser = await userManager.FindByNameAsync(userName);
            if (existingUser == null)
            {
                var newUser = new ApplicationUser
                {
                    UserName = userName,
                    Email = docente.EmailIDoc ?? docente.EmailPDoc, 
                    EmailConfirmed = true,
                    UserType = UserType.Docente,
                    DocenteRfc = docente.Rfc
                };
                var result = await userManager.CreateAsync(newUser, DefaultPass);
                if (result.Succeeded)
                {
                    await userManager.AddToRoleAsync(newUser, "Docente");
                }
                else
                {
                    logger.LogError($"Error creating user {userName}: {string.Join(", ", result.Errors.Select(e => e.Description))}");
                }
            }
        }
    }
    private async Task SeedGestionAsync()
    {
        var gestiones = await context.Gestion.Where(g => g.Usuario != null).ToListAsync();
        foreach (var gestion in gestiones)
        {
            string userName = $"{gestion.Usuario}";
            var existingUser = await userManager.FindByNameAsync(userName);
            if (existingUser == null)
            {
                var newUser = new ApplicationUser
                {
                    UserName = userName,
                    UserType = UserType.Gestion,
                    GestionUsuario = gestion.Usuario
                };
                var result = await userManager.CreateAsync(newUser, DefaultPass);
                if (result.Succeeded)
                {
                    await userManager.AddToRoleAsync(newUser, "Gestion");
                }
                else
                {
                    logger.LogError($"Error creating user {userName}: {string.Join(", ", result.Errors.Select(e => e.Description))}");
                }
            }
        }
    }
}