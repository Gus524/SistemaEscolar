---
name: bounded-context-map
description: Strategic domain categorization and inter-context communication patterns.
domain: backend
---

## Domain Classifications
1. **Core Domains (High Business Value):**
   - **Products (Productos):** Rules of the game, templates, terms, accessory rules.
   - **Loans (Préstamos):** Loan lifecycle, amortization tables, interest calculation, and status transitions.
   - **Savings (Ahorros):** Capital contributions, yield calculation, balance tracking.
   - **Operations (Operaciones):** Cross-context orchestration (refinancing, restructuring, liquidation) and PAG file generation.
2. **Supporting Subdomains:**
   - **Affiliation (Afiliación):** Member lifecycle, enrollment status, hierarchical dependencies.
   - **Accounting (Contabilidad):** Bank disbursements, statement reconciliations.
3. **Generic Subdomains:**
   - **IAM:** Authentication, RBAC authorization, tenant identity claims.
