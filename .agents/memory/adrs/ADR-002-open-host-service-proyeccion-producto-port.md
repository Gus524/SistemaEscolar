# ADR-002: Open Host Service Port Interface para Proyección Actuarial de Productos

- **Date:** 2026-08-22
- **Status:** APPROVED
- **Phase & Target:** State 7 - Core.Productos Domain Modeling & Cross-Context Integration (`IProyeccionProductoPort`)

## Context & Architectural Recommendation
El Bounded Context de **Productos** actúa como motor de reglas actuariales e inmutables en instante cero. Para permitir que el Bounded Context de **Préstamos** (Downstream) instancie créditos (`CondicionesOriginales`) de manera síncrona sin duplicar fórmulas financieras ni violar límites de contexto, se requiere desacoplar ambos dominios a través del puerto `IProyeccionProductoPort`.

## Technical Justification
`Productos` expone el puerto `IProyeccionProductoPort` con el método ubicuo `ObtenerProyeccion` (Open Host Service). Este puerto retorna el Value Object `ProyeccionPrestamo` enriquecido con `Periodicidad`, `TipoPrestamo` y la lista de `ImpactoFinanciero` (incluyendo la bandera `EsInteres`). El BC de Préstamos consume esta proyección para instanciar la entidad `Prestamo` respetando las reglas de inmutabilidad del contrato.

## Accepted Technical Debt & Trade-Offs
- La interfaz del puerto se define e implementa en el Bounded Context de Productos (`Core.Productos.Domain.Ports`), requiriendo que los consumidores respeten el contrato publicado.
- Mínima deuda técnica asumida: la consulta síncrona acopla temporalmente el proceso de originación al puerto de consulta de Productos, pero garantiza consistencia inmediata en la interfaz de usuario.
