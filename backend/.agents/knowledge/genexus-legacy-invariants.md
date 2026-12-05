---
name: genexus-legacy-invariants
description: Immutable read-only constraints for legacy GeneXus tables and database schemas.
domain: backend
---

# GeneXus Legacy Schema & Backend Architecture Invariants

This knowledge base is dedicated strictly to Backend Domain & Persistence Specialists (`strategic-ddd-architect`, `acl-legacy-integration-expert`, `tactical-ddd-modeler`).

## 1. Immutable GeneXus Legacy Schema Invariant (Read-Only Mandate)
- **STRICT TABLE INVARIANT:** All GeneXus legacy tables and database schemas are strictly **READ-ONLY** external assets.
- **ABSOLUTE PROHIBITION:** No backend agent is EVER permitted to propose, write, or execute:
  1. `ALTER TABLE`, `DROP TABLE`, `CREATE TABLE`, `TRUNCATE TABLE` or DDL scripts targeting GeneXus legacy database tables.
  2. Entity Framework Core migrations or SQL DDL modifications targeting GeneXus tables.
  3. Modifying legacy POCO mappings in a manner that assumes database schema mutations.
- **TENANT SQL VIEWS ALLOWANCE:** Creation and versioning of SQL Views (`CREATE VIEW`, `ALTER VIEW`) is **PERMITTED and ENCOURAGED** to build optimized read projections for specific tenants, provided all SQL View scripts reside in authorized tenant view directories (`backend/[TENANT]/Views/*.sql`).
- **ACL Pattern Mandate:** All integration with GeneXus tables MUST occur strictly through Anti-Corruption Layer (ACL) read-adapters, SQL Views, or repository implementations that map legacy tables to clean, isolated domain aggregates.

## 2. Hexagonal Clean Architecture Boundary Invariant
- **Domain Isolation:** The Domain layer MUST NOT depend on Infrastructure, Application Handlers, or Persistence POCOs.
- **ACL Boundary:** Legacy POCOs (`Tables/*`) MUST NOT leak outside the Anti-Corruption Layer into Domain or Application services.
