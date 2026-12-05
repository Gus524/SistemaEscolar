import { describe, expect, test } from 'bun:test';
import { checkFrontendInvariants, maxNestedDivs, type FileSystem } from '../verify-frontend-invariants';

const APP = 'frontend/SistemaEscolarFront/src/app';

function memoryFs(files: Record<string, string>): FileSystem {
  return { exists: (p) => p in files, read: (p) => files[p] ?? null };
}

describe('verify:frontend-invariants', () => {
  test('exige barril index.ts en core/services/<contexto>', () => {
    const files = { [`${APP}/core/services/becas/becas-api.ts`]: 'export class BecasApi {}' };
    const v = checkFrontendInvariants(Object.keys(files), memoryFs(files));
    expect(v.map((x) => x.rule)).toEqual(['barril']);
  });

  test('import profundo desde otra carpeta se rechaza; dentro de la misma carpeta se permite', () => {
    const page = `${APP}/features/alumno/horario/pages/p/p.ts`;
    const facade = `${APP}/core/services/horario/alumno-horario-facade.ts`;
    const files = {
      [page]: "import { HorarioApi } from '@app/core/services/horario/horario-api';",
      [facade]: "import { HorarioApi } from '@app/core/services/horario/horario-api';",
      [`${APP}/core/services/horario/index.ts`]: "export * from './horario-api';",
    };
    const v = checkFrontendInvariants([page, facade], memoryFs(files));
    expect(v).toHaveLength(1);
    expect(v[0]).toMatchObject({ file: page, rule: 'import-profundo' });
    expect(v[0].message).toContain("Usa '@app/core/services/horario'");
  });

  test('un componente presentacional no importa servicios de datos ni HttpClient', () => {
    const file = `${APP}/shared/ui/tarjeta/tarjeta.ts`;
    const files = { [file]: "import { HttpClient } from '@angular/common/http';\nimport { AuthState } from '@app/core/services/auth';" };
    expect(checkFrontendInvariants([file], memoryFs(files)).map((x) => x.rule)).toEqual(['presentacional-con-datos']);
  });

  test('anti-Divitis en .html y en plantillas inline', () => {
    expect(maxNestedDivs('<div><div><div></div></div></div>')).toBe(3);
    expect(maxNestedDivs('<div><section><div><div></div></div></section></div>')).toBe(2);
    expect(maxNestedDivs('<div><div><br><div><img src="x"><div>x</div></div></div></div>')).toBe(4);
    const html = `${APP}/shared/ui/x/x.html`;
    const ts = `${APP}/shared/ui/y/y.ts`;
    const files = {
      [html]: '<div><div><div><div>texto</div></div></div></div>',
      [ts]: 'template: `<article><div><div><div><div>x</div></div></div></div></article>`',
    };
    expect(checkFrontendInvariants([html, ts], memoryFs(files)).map((x) => x.rule)).toEqual(['divitis', 'divitis']);
  });

  test('ignora pruebas, archivos fuera del frontend y archivos borrados', () => {
    const files = { [`${APP}/shared/ui/x/x.spec.ts`]: "import { HttpClient } from '@angular/common/http';" };
    expect(checkFrontendInvariants([...Object.keys(files), 'backend/X.cs', `${APP}/borrado.ts`], memoryFs(files))).toEqual([]);
  });
});
