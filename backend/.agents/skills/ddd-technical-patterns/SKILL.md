---
name: ddd-technical-patterns
description: Patrones tácticos DDD del backend real (agregados, value objects, invariantes) en C# 12. Úsala cuando modeles o modifiques entidades, agregados o value objects de Domain, o cuando muevas una regla de negocio de un handler al dominio.
---

# Patrones tácticos DDD

## Cuándo usar esta skill

- Al agregar comportamiento o invariantes a una entidad de `Domain/Entities`.
- Al crear un value object en `Domain/ValueObjects`.
- Al mover una regla que hoy vive en un handler hacia el agregado que le corresponde.

## Cómo usarla

### 1. Reglas

1. **La invariante vive en el agregado que la protege.** El handler carga el agregado, llama a su método y guarda; no evalúa reglas de negocio.
2. **Colecciones encapsuladas:** lista privada `_detalles` expuesta como `IReadOnlyCollection<T>`; se modifica solo con métodos del agregado (como hace `Inscripcion.AgregarMateria`).
3. **Constructor privado sin parámetros** para EF Core cuando la entidad se crea por fábrica.
4. **Value objects inmutables:** `readonly record struct` para valores simples (`HorarioBloque`) o clase sin setters con fábrica estática (`HorarioTemporal.FromGrupoHorarioEntity`). Validan en su construcción.
5. **Nulos explícitos:** si una propiedad es `int?` (p. ej. `GrupoHorario.Disponibles`), la regla decide qué significa `null` y lo prueba. Una comparación `null < 1` da `false` en C#: nunca la uses como validación.
6. **Errores:** según `/backend/.agents/rules/domain-error-policy.md`.
7. **No refactorices de más:** las entidades existentes con setters públicos se dejan así salvo que la tarea lo pida (deuda registrada en `backend-architecture.md`).

### 2. Ejemplo

```csharp
// ✅ La regla vive en la entidad y trata el nulo explícitamente
public void VerificarCupoDisponible()
{
    if (Disponibles is null or < 1)
        throw new InvalidOperationException($"No hay cupo disponible en la materia {NoMateria}.");
}

// ❌ La regla vive en el handler y deja pasar el nulo
if (grupo.Disponibles < 1) throw new ApiException("Sin cupo");
```
