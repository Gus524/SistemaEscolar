import fs from 'node:fs';

interface HookInput {
  toolCall?: {
    name?: string;
    args?: {
      CommandLine?: string;
    };
  };
}

interface HookOutput {
  decision: 'allow' | 'deny' | 'ask' | 'force_ask';
  reason?: string;
}

function main() {
  try {
    const rawInput = fs.readFileSync(0, 'utf8');
    if (!rawInput || rawInput.trim().length === 0) {
      console.log(JSON.stringify({ decision: 'allow' }));
      process.exit(0);
    }

    const payload: HookInput = JSON.parse(rawInput);
    const commandLine = payload.toolCall?.args?.CommandLine?.trim() || '';

    // Check for un-scoped test commands
    const isUnscopedTest =
      /^(dotnet\s+test|npm\s+test|pytest)(\s+|$)/i.test(commandLine) ||
      (/^(bun\s+test)(\s+|$)/i.test(commandLine) && !commandLine.includes('scripts/sdd') && !commandLine.includes('scripts/agent-lint'));

    if (isUnscopedTest) {
      const output: HookOutput = {
        decision: 'deny',
        reason:
          '[GOVERNANCE HOOK BREACH] La ejecución de pruebas globales no acotadas está restringida. Debe ejecutar exclusivamente: bun run test:scoped --bc=<bc_name>.'
      };
      console.log(JSON.stringify(output));
      process.exit(0);
    }

    console.log(JSON.stringify({ decision: 'allow' }));
    process.exit(0);
  } catch {
    console.log(JSON.stringify({ decision: 'allow' }));
    process.exit(0);
  }
}

main();
