import { runFormatValidator } from './validate-formats';
import { runDryValidator } from './validate-dry';
import { runScriptUsageValidator } from './validate-sdd-script-usage';

function main() {
  console.log('=== AGENTIC ENVIRONMENT & GOVERNANCE LINTER ===');
  console.log('Running governance audits on Agents, Skills, Rules, and SDD Scripts...\n');

  const formatErrors = runFormatValidator();
  const dryErrors = runDryValidator();
  const scriptErrors = runScriptUsageValidator();

  const allErrors = [...formatErrors, ...dryErrors, ...scriptErrors];

  if (allErrors.length === 0) {
    console.log('✅ SUCCESS: All Agent prompts, Skills, Rules, and SDD Script invocations conform strictly to Governance Invariants!');
    process.exit(0);
  }

  console.error(`❌ GOVERNANCE BREACH DETECTED: Found ${allErrors.length} violation(s):\n`);

  for (const error of allErrors) {
    console.error(`  - [${error.rule}] ${error.file}`);
    console.error(`    ${error.message}\n`);
  }

  process.exit(1);
}

main();
