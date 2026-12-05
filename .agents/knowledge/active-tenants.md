---
name: active-tenants
description: Listing of the 10 active organizational tenants (Fideicomisos) sharing unified domain logic.
domain: cross-cutting
---

# Tenant Inventory & Migration Priority

## Primary Pilot System
- **HospitalCentral:** Primary target for the Strangler Fig migration pattern and initial persistence validation.

## Supported Multi-Tenant Systems
All 11 tenants execute against the same Core Domain models using isolated databases:
1. `JubiladosSLP` (Jubilados San Luis Potosí)
2. `DIII` (Fideicomiso D-III-1)
3. `FA` (Fondo de Ahorro)
4. `FS` (Fondo de Seguro)
5. `FIVITE` (Fideicomiso de Vivienda)
6. `HomologadosSLP` (Personal Homologado San Luis Potosí)
7. `HomologadosZac` (Personal Homologado Zacatecas)
8. `JubiladosZac` (Jubilados Zacatecas)
9. `SITTEZ` (Sindicato Independiente Zacatecas)
10. `HospitalCentral` (Pilot)

## Core Invariant
- Core Domain models MUST NEVER include `switch(tenantId)` branching. Invariants must accommodate all 10 systems through domain configuration templates (`PlantillaPrestamo`, `Accesorio`).
