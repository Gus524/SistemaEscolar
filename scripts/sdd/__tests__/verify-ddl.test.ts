import { expect, test, describe } from 'bun:test';
import { checkDdlInvariants } from '../verify-ddl-invariants';

describe('verify-ddl-invariants script unit tests', () => {
  test('passes when no DDL or SQL files are staged', () => {
    const stagedFiles = ['backend/Loans/Domain/Loan.cs', 'frontend/libs/loans/feature/loans.ts'];
    const diffText = `
+ public class Loan { public string Id { get; } }
    `.trim();

    const result = checkDdlInvariants(stagedFiles, diffText);
    expect(result.ok).toBe(true);
    expect(result.reason).toBeUndefined();
  });

  test('blocks EF Core migration files targeting backend tables', () => {
    const stagedFiles = ['backend/Loans/Migrations/20260818_AddColumn.cs'];
    const diffText = `
+ public partial class AddColumn : Migration {}
    `.trim();

    const result = checkDdlInvariants(stagedFiles, diffText);
    expect(result.ok).toBe(false);
    expect(result.reason).toContain('CRITICAL INVARIANT VIOLATION: EF Core migration file staged');
  });

  test('blocks ALTER TABLE statements against GeneXus legacy tables', () => {
    const stagedFiles = ['backend/Loans/Infrastructure/schema.sql'];
    const diffText = `
+ ALTER TABLE PRESTAMO ADD RefinanceStatus VARCHAR(20);
    `.trim();

    const result = checkDdlInvariants(stagedFiles, diffText);
    expect(result.ok).toBe(false);
    expect(result.reason).toContain("Attempted DDL operation 'ALTER TABLE'");
  });

  test('blocks CREATE TABLE statements', () => {
    const stagedFiles = ['backend/Loans/Infrastructure/schema.sql'];
    const diffText = `
+ CREATE TABLE NewLoanTable (Id INT PRIMARY KEY);
    `.trim();

    const result = checkDdlInvariants(stagedFiles, diffText);
    expect(result.ok).toBe(false);
    expect(result.reason).toContain("Attempted DDL operation 'CREATE TABLE'");
  });

  test('allows CREATE VIEW when located in authorized tenant Views directory', () => {
    const stagedFiles = ['backend/TenantA/Views/vw_AmortizacionRefinanciamiento.sql'];
    const diffText = `
+ CREATE VIEW vw_AmortizacionRefinanciamiento AS SELECT PreFolio, PreMonto FROM PRESTAMO;
    `.trim();

    const result = checkDdlInvariants(stagedFiles, diffText);
    expect(result.ok).toBe(true);
    expect(result.reason).toBeUndefined();
  });

  test('blocks SQL View script if placed outside authorized tenant Views directory', () => {
    const stagedFiles = ['backend/UnsafeLocation/vw_Amortizacion.sql'];
    const diffText = `
+ CREATE VIEW vw_Amortizacion AS SELECT * FROM PRESTAMO;
    `.trim();

    const result = checkDdlInvariants(stagedFiles, diffText);
    expect(result.ok).toBe(false);
    expect(result.reason).toContain("must be located inside an authorized tenant Views directory");
  });
});
