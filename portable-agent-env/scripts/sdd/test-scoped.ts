import { execSync } from 'node:child_process';

function parseArgs() {
  const args = process.argv.slice(2);
  const parsed: Record<string, string> = {};

  for (let i = 0; i < args.length; i++) {
    const arg = args[i];
    if (arg.startsWith('--')) {
      const parts = arg.substring(2).split('=');
      const key = parts[0];
      const val = parts.length > 1 ? parts.slice(1).join('=') : args[++i];
      parsed[key] = val;
    }
  }

  return parsed;
}

function main() {
  const args = parseArgs();
  const bc = args['bc'];
  const testType = args['type'] || 'unit'; // 'unit' | 'integration' | 'all'
  const scope = args['scope'] || 'backend'; // 'backend' | 'frontend'
  const coverage = args['coverage'] === 'true' || args['coverage'] === '';

  // Reject execution if --bc is missing to prevent local resource waste
  if (!bc && scope === 'backend') {
    console.error('[GOVERNANCE BREACH] test-scoped failed: Parameter --bc=<BC_NAME> is mandatory to prevent local resource waste.');
    console.error('Usage: bun run test:scoped --bc=<BC_NAME> [--type=unit|integration|all] [--scope=backend|frontend]');
    process.exit(1);
  }

  if (scope === 'frontend') {
    console.log(`[test-scoped] Running frontend tests for BC '${bc || 'all'}'...`);
    const covArg = coverage ? '--coverage' : '';
    try {
      execSync(`cd frontend/fideicomisos-web && bun run test ${covArg}`.trim(), { stdio: 'inherit' });
      process.exit(0);
    } catch (err) {
      console.error(`[test-scoped] Frontend tests failed.`);
      process.exit(1);
    }
  }

  let projectPath = 'backend/UnitTests/UnitTests.csproj';
  if (testType === 'integration') {
    projectPath = 'backend/IntegrationTests/IntegrationTests.csproj';
  } else if (testType === 'all') {
    projectPath = 'backend/FideicomisosBack.sln';
  }

  // Filter strictly by BC namespace
  const filterArg = `--filter "FullyQualifiedName~.${bc}."`;
  const covArg = coverage ? '--collect:"XPlat Code Coverage"' : '';
  const command = `dotnet test ${projectPath} ${filterArg} ${covArg}`.trim();

  console.log(`[test-scoped] Executing targeted scope tests for BC '${bc}': ${command}`);
  try {
    execSync(command, { stdio: 'inherit' });
    console.log(`[test-scoped] Scoped test suite for BC '${bc}' (${testType}) PASSED cleanly.`);
    process.exit(0);
  } catch (err) {
    console.error(`[test-scoped] Scoped test suite failed for BC '${bc}' (${testType}).`);
    process.exit(1);
  }
}

main();
