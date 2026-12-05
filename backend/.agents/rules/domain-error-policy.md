---
name: domain-error-policy
description: Política obligatoria de manejo de errores de dominio y de aplicación en el backend real.
scope: backend
type: architectural-policy
---

# Política de errores del backend

Aplica a todo código nuevo o modificado en `Domain` y `Application`.

## Reglas

1. **Invariantes del dominio:** un agregado o value object que detecta una violación de su invariante lanza:
   - `InvalidOperationException` si la operación no está permitida en el estado actual (p. ej. "No hay cupo disponible en el grupo…").
   - `ArgumentException` / `ArgumentOutOfRangeException` si el dato de entrada de un value object es inválido.
   El mensaje se escribe **en español** y describe la regla desde el punto de vista del usuario.
2. **El dominio no conoce HTTP ni `Application`:** nunca lanza `ApiException`, `ValidationException` ni devuelve `Response<T>`.
3. **Reglas detectadas en el handler:** si la regla no pertenece a ningún agregado (p. ej. el alumno no existe), el handler lanza `ApiException` (→ 400) o devuelve `Response<T>.NotFound(...)` en queries.
4. **Validación de entrada:** forma y obligatoriedad de los datos se validan con un `AbstractValidator<T>` de FluentValidation, no con `if` en el handler.
5. **No se atrapan excepciones para ocultarlas:** sin `catch` vacíos ni `catch (Exception)` que conviertan errores en éxito.

## Deuda conocida

`ErrorHandlerMiddleware` traduce a HTTP 500 cualquier excepción que no sea `ApiException` o `ValidationException`, así que hoy las violaciones de invariantes del dominio llegan como 500. Corregirlo (p. ej. con una `DomainException` mapeada a 400) cambia el contrato HTTP: requiere una tarea ODD propia y un ADR.
