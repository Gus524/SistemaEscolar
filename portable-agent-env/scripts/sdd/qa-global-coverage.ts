import { execSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { readActiveSpec } from './spec-init';

function parseArgs() {
  const args = process.argv.slice(2);
  const parsed: Record<string, string> = {};
  for (let i = 0; i < args.length; i++) {
    if (args[i].startsWith('--')) {
      const parts = args[i].substring(2).split('=');
      parsed[parts[0]] = parts.length > 1 ? parts.slice(1).join('=') : args[++i];
    }
  }
  return parsed;
}

const LEGACY_TENANT_PACKAGES = new Set([
  'FA',
  'FS',
  'FIVITE',
  'DIII',
  'SITTEZ',
  'HomologadosSLP',
  'HomologadosZac',
  'JubiladosSLP',
  'JubiladosZac',
  'HospitalCentral',
  'Shared',
  'FileStorage'
]);

function findAllCoberturaFiles(startDir: string): string[] {
  const results: string[] = [];
  if (!fs.existsSync(startDir)) return results;

  function recurse(dir: string) {
    const files = fs.readdirSync(dir);
    for (const file of files) {
      const fullPath = path.join(dir, file);
      if (fs.statSync(fullPath).isDirectory()) {
        recurse(fullPath);
      } else if (file === 'coverage.cobertura.xml' || file === 'cobertura-coverage.xml') {
        results.push(fullPath);
      }
    }
  }

  recurse(startDir);
  return results;
}

function parsePackagesFromXml(xmlContent: string): Map<string, number> {
  const packagesMap = new Map<string, number>();
  const packageRegex = /<package\s+name="([^"]+)"\s+line-rate="([0-9.]+)"/g;
  let match;
  while ((match = packageRegex.exec(xmlContent)) !== null) {
    const pkgName = match[1];
    const rate = parseFloat(match[2]) * 100;
    const currentMax = packagesMap.get(pkgName) ?? 0;
    if (rate > currentMax) {
      packagesMap.set(pkgName, rate);
    }
  }
  return packagesMap;
}

function main() {
  const args = parseArgs();
  const activeSpec = readActiveSpec();
  const scope = args['scope'] || activeSpec?.scope || 'backend'; // 'backend' | 'frontend'
  const coreThreshold = parseFloat(args['core-threshold'] || args['threshold'] || '80');
  const commonThreshold = parseFloat(args['common-threshold'] || '75');
  const webapiThreshold = parseFloat(args['webapi-threshold'] || '30');
  const legacyThreshold = parseFloat(args['legacy-threshold'] || '0');

  console.log(`[qa-coverage] Ejecutando pruebas globales para ${scope} (Core: ${coreThreshold}%, Common: ${commonThreshold}%, WebApi: ${webapiThreshold}%, Heredados: ${legacyThreshold}%)...`);

  if (scope === 'frontend') {
    try {
      const jestCmd = `cd frontend/fideicomisos-web && bun run test --coverage --coverageThreshold='{"global":{"lines":${coreThreshold}}}'`;
      execSync(jestCmd, { stdio: 'inherit' });
      console.log(`[qa-coverage] Pruebas de Frontend y cobertura exitosas.`);
      process.exit(0);
    } catch (err) {
      console.error(`[qa-coverage] Falla en pruebas frontend o la cobertura es menor a ${coreThreshold}%. El reporte QA NO debe ser generado.`);
      process.exit(1);
    }
  }

  // Backend
  try {
    execSync('rm -rf backend/**/TestResults', { stdio: 'ignore' });
  } catch (e) {}

  const command = `dotnet test backend/FideicomisosBack.sln --collect:"XPlat Code Coverage"`;
  try {
    execSync(command, { stdio: 'inherit' });
  } catch (err) {
    console.error(`[qa-coverage] Pruebas backend FALLARON. El reporte QA NO debe ser generado.`);
    process.exit(1);
  }

  const coverageFiles = findAllCoberturaFiles(path.resolve('backend'));
  if (coverageFiles.length === 0) {
    console.error(`[qa-coverage] Error: No se encontraron archivos coverage.cobertura.xml`);
    process.exit(1);
  }

  const combinedPackageCoverage = new Map<string, number>();
  for (const file of coverageFiles) {
    const xmlContent = fs.readFileSync(file, 'utf8');
    const parsedMap = parsePackagesFromXml(xmlContent);
    for (const [pkg, rate] of parsedMap.entries()) {
      const existing = combinedPackageCoverage.get(pkg) ?? 0;
      if (rate > existing) {
        combinedPackageCoverage.set(pkg, rate);
      }
    }
  }

  console.log('\n--- DESGLOSE DE COBERTURA POR MÓDULO BACKEND ---');
  let hasStrictFailures = false;

  for (const [pkgName, rate] of combinedPackageCoverage.entries()) {
    const isLegacy = LEGACY_TENANT_PACKAGES.has(pkgName);
    let requiredThreshold = isLegacy ? legacyThreshold : coreThreshold;

    if (pkgName === 'Common') requiredThreshold = commonThreshold;
    if (pkgName === 'WebApi') requiredThreshold = webapiThreshold;

    const status = rate >= requiredThreshold ? 'OK' : 'FALLA';

    console.log(`- Módulo [${pkgName}] (${isLegacy ? 'Heredado Incremental' : 'Principal Requiring Gate'}): ${rate.toFixed(2)}% (Requerido: ${requiredThreshold}%) -> ${status}`);

    if (rate < requiredThreshold) {
      hasStrictFailures = true;
    }
  }

  console.log('------------------------------------------------\n');

  if (hasStrictFailures) {
    console.error(`[qa-coverage] FALLA: Uno o más módulos principales no alcanzan su umbral configurado. El reporte QA NO debe generarse.`);
    process.exit(1);
  }

  console.log(`[qa-coverage] ÉXITO: Todos los módulos principales cumplen con sus umbrales exigidos.`);
  process.exit(0);
}

main();
