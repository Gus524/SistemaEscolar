import fs from 'node:fs';
import path from 'node:path';
import { stateRoot } from './common';

export interface TelemetryEntry {
  event: 'tool' | 'blocked';
  tool?: string;
  agent?: string;
  target?: string;
  reason?: string;
  [key: string]: unknown;
}

export function telemetryPath(): string {
  return path.join(stateRoot(), '.sdd', 'telemetry.jsonl');
}

/** Agrega una línea JSON a .sdd/telemetry.jsonl con la fase y la spec activas. Nunca lanza. */
export function appendTelemetry(entry: TelemetryEntry) {
  try {
    const specFile = path.join(stateRoot(), '.sdd', 'active_spec.json');
    const spec = fs.existsSync(specFile) ? JSON.parse(fs.readFileSync(specFile, 'utf8')) : null;
    fs.mkdirSync(path.dirname(telemetryPath()), { recursive: true });
    const line = { at: new Date().toISOString(), spec: spec?.slug ?? null, phase: spec?.current_phase ?? null, ...entry };
    fs.appendFileSync(telemetryPath(), `${JSON.stringify(line)}\n`, 'utf8');
  } catch {
    /* la telemetría nunca debe romper un hook */
  }
}

export function readTelemetry(): (TelemetryEntry & { at: string; spec: string | null; phase: number | null })[] {
  if (!fs.existsSync(telemetryPath())) return [];
  return fs
    .readFileSync(telemetryPath(), 'utf8')
    .split('\n')
    .filter((l) => l.trim())
    .flatMap((l) => {
      try {
        return [JSON.parse(l)];
      } catch {
        return [];
      }
    });
}
