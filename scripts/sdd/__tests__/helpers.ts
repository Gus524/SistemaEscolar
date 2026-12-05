import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';

/** Crea una raíz de estado temporal (.sdd/ y specs/) aislada del repositorio real. */
export function makeStateRoot(): string {
  return fs.mkdtempSync(path.join(os.tmpdir(), 'odd-state-'));
}

export function removeDir(dir: string) {
  fs.rmSync(dir, { recursive: true, force: true });
}

export interface ScriptResult {
  exitCode: number;
  stdout: string;
  stderr: string;
}

/** Ejecuta un script de scripts/sdd con ODD_STATE_ROOT apuntando a la raíz temporal. */
export function runScript(script: string, args: string[], stateRoot: string, stdin?: string): ScriptResult {
  const proc = Bun.spawnSync(['bun', 'run', `scripts/sdd/${script}`, ...args], {
    env: { ...process.env, ODD_STATE_ROOT: stateRoot },
    stdin: stdin !== undefined ? new TextEncoder().encode(stdin) : undefined,
  });
  return { exitCode: proc.exitCode ?? 1, stdout: proc.stdout.toString(), stderr: proc.stderr.toString() };
}

export const VALID_INTENT = `# Intent: cupo-nulo

## 1. Objetivo y Alcance
Una Inscripcion no debe aceptar un GrupoHorario sin cupo disponible.
Impacta: Domain/Entities/GrupoHorario.cs, handlers de Reinscripcion.

## 2. Invariantes y Reglas de Negocio
- Un GrupoHorario con Disponibles nulo no admite inscripción.
- Un GrupoHorario con Disponibles menor a 1 no admite inscripción.

## 3. Contratos de Frontera
\`\`\`csharp
public void VerificarCupoDisponible();
\`\`\`

## 4. Skills Aplicables
- ddd-technical-patterns
- dotnet-testing-strategy

## 5. Criterios de Aceptación
- [ ] Inscribir con Disponibles nulo lanza InvalidOperationException.
- [ ] Inscribir con Disponibles = 0 lanza InvalidOperationException.
`;

export const VALID_EXPLORER = `## SUMMARY
Reinscripción valida cupo en el handler.

## TELEMETRY
- **Archivos a tocar:** 3

## DETAIL
ValidarReinscripcionCommandHandler.cs:46 compara Disponibles < 1.
`;
