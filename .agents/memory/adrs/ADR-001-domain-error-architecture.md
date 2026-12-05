# ADR-001: Migración a la Arquitectura de Errores de Dominio Fuertemente Tipados

- **Status:** Implemented
- **Date:** 2026-08-21
- **Domain:** Backend C# (`Core.SharedKernel` y Bounded Contexts)

## Context

Anteriormente, los modelos de dominio (entidades, Value Objects y servicios) señalaban violaciones de invariantes de negocio mediante excepciones con cadenas de texto crudas (`throw new DomainException("mensaje en texto plano")`) o respuestas ad-hoc. Asimismo, los CQRS Handlers retornaban respuestas de error arbitrarias mediante `Response.Fail("cadena")`. 

Esta práctica introducía problemas significativos de mantenibilidad:
1. Inexistencia de un catálogo estandarizado y centralizado de errores por Bounded Context.
2. Fragilidad en pruebas unitarias e integración que dependían de aserciones de coincidencia exacta sobre textos arbitrarios.
3. Falta de garantías para mantener el Lenguaje Ubicuo en español en los mensajes devueltos al usuario/API.

## Technical Justification

Se aprobó e implementó la migración completa del backend hacia la nueva arquitectura de errores de dominio bajo las directrices de `backend/.agents/rules/domain-error-policy.md`:

1. **Estructura Base (`Error`):** Adopción del tipo inmutable `readonly record struct Error(string Clave, string Mensaje)` en `Core.SharedKernel.Domain.Errors`.
2. **Excepción de Dominio Estricta (`DomainException`):** Requerimiento obligatorio de lanzar violaciones de invariantes passing un objeto `Error` tipado (`throw new DomainException(Error)`).
3. **Catálogos Estáticos por Bounded Context:** Creación de catálogos de errores estáticos en español (`ErroresIAM`, `ErroresPrestamo`, `ErroresProducto`, `ErroresSharedKernel`) ubicados en `Domain/Errors/` de cada módulo.
4. **Sintaxis Idiomática (`using static`):** Agregados, entidades y Value Objects importan sus catálogos correspondientes vía `using static` y lanzan excepciones con identificadores claros en español.
5. **Estrategia de Ejecución Secuencial (Opción C):** Refactorización modular en 4 fases ejecutivas por Bounded Context (`IAM` -> `Prestamos` -> `Productos` -> `SharedKernel`), garantizando commits atómicos y compilación limpia con 367 pruebas unitarias e integración pasadas al 100%.

## Accepted Technical Debt

- **Deprecación del Constructor Legacy:** Se mantiene temporalmente el constructor `DomainException(string mensaje)` etiquetado con `[Obsolete("Usar DomainException(Error error) con un catálogo de errores en español.", false)]` para preservar la retrocompatibilidad con posibles componentes de infraestructura no migrados.
- **Plan de Liquidación:** Programar la remoción física definitiva del constructor string de `DomainException.cs` en la siguiente iteración de limpieza arquitectónica general.
