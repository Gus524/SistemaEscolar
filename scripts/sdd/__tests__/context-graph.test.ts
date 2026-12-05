import { describe, expect, test } from 'bun:test';
import {
  buildGraph,
  collectSources,
  declaredSymbols,
  estimateTokens,
  personalizedPageRank,
  resolveSeeds,
  selectByBudget,
  type SourceFile,
} from '../context-extract';

const B = 'backend/SistemaEscolarBack';
const files: SourceFile[] = [
  { path: `${B}/Domain/Entities/GrupoHorario.cs`, content: 'public class GrupoHorario { public int? Disponibles { get; set; } }' },
  { path: `${B}/Domain/Entities/Inscripcion.cs`, content: 'public class Inscripcion { public void AgregarMateria(GrupoHorario g) {} }' },
  {
    path: `${B}/Application/Features/Reinscripcion/ValidarHandler.cs`,
    content: '// usa GrupoHorario e Inscripcion\npublic class ValidarHandler { Inscripcion i; GrupoHorario g; Response<bool> r; }',
  },
  { path: `${B}/Application/Wrapper/Response.cs`, content: 'public class Response<T> { }' },
  { path: `${B}/Domain/Entities/Docente.cs`, content: 'public class Docente { public string Rfc { get; set; } }' },
  { path: `${B}/Application/Features/DatosPersonales/DocenteHandler.cs`, content: 'public class DocenteHandler { Docente d; Response<int> r; }' },
];

describe('pre-inferencia: grafo + PageRank', () => {
  test('extrae símbolos declarados en C# y TypeScript', () => {
    expect(declaredSymbols(files[0])).toEqual(['GrupoHorario']);
    expect(declaredSymbols({ path: 'x.ts', content: 'export const carreraAdapter = 1;\nexport interface Carrera {}\nconst interno = 2;' })).toEqual([
      'carreraAdapter',
      'Carrera',
    ]);
  });

  test('crea aristas por uso de símbolos e ignora comentarios', () => {
    const graph = buildGraph(files);
    expect([...graph.edges.get(`${B}/Domain/Entities/Inscripcion.cs`)!]).toEqual([`${B}/Domain/Entities/GrupoHorario.cs`]);
    expect([...graph.edges.get(`${B}/Application/Features/Reinscripcion/ValidarHandler.cs`)!].sort()).toEqual([
      `${B}/Application/Wrapper/Response.cs`,
      `${B}/Domain/Entities/GrupoHorario.cs`,
      `${B}/Domain/Entities/Inscripcion.cs`,
    ]);
    const commentOnly = buildGraph([files[0], { path: 'c.cs', content: '// GrupoHorario\npublic class C {}' }]);
    expect(commentOnly.edges.get('c.cs')!.size).toBe(0);
  });

  test('PageRank personalizado prioriza el vecindario de la semilla y suma 1', () => {
    const graph = buildGraph(files);
    const rank = personalizedPageRank(graph, [`${B}/Domain/Entities/GrupoHorario.cs`]);
    const total = [...rank.values()].reduce((a, b) => a + b, 0);
    expect(total).toBeCloseTo(1, 6);
    expect(rank.get(`${B}/Domain/Entities/Inscripcion.cs`)!).toBeGreaterThan(rank.get(`${B}/Domain/Entities/Docente.cs`)!);
    expect(rank.get(`${B}/Application/Features/Reinscripcion/ValidarHandler.cs`)!).toBeGreaterThan(
      rank.get(`${B}/Application/Features/DatosPersonales/DocenteHandler.cs`)!,
    );
  });

  test('respeta el presupuesto de tokens y siempre incluye las semillas', () => {
    const graph = buildGraph(files);
    const seed = `${B}/Domain/Entities/GrupoHorario.cs`;
    const selected = selectByBudget(files, personalizedPageRank(graph, [seed]), [seed], estimateTokens(files[0].content) + 30);
    expect(selected[0]).toMatchObject({ path: seed, seed: true });
    expect(selected.reduce((s, f) => s + f.tokens, 0)).toBeLessThanOrEqual(estimateTokens(files[0].content) + 30);
    expect(selected.map((f) => f.path)).not.toContain(`${B}/Domain/Entities/Docente.cs`);
  });

  test('resuelve semillas por ruta o por nombre de tipo', () => {
    const graph = buildGraph(files);
    expect(resolveSeeds(['Inscripcion', `./${B}/Application/Wrapper/Response.cs`, 'NoExiste'], graph)).toEqual({
      seeds: [`${B}/Domain/Entities/Inscripcion.cs`, `${B}/Application/Wrapper/Response.cs`],
      unresolved: ['NoExiste'],
    });
  });

  test('en el repositorio real, la semilla GrupoHorario trae el flujo de reinscripción y poda la mayor parte', () => {
    const real = collectSources('backend');
    const graph = buildGraph(real);
    const { seeds } = resolveSeeds(['GrupoHorario'], graph);
    const selected = selectByBudget(real, personalizedPageRank(graph, seeds), seeds, 8000);
    const paths = selected.map((f) => f.path);
    expect(paths).toContain(`${B}/Domain/Entities/Inscripcion.cs`);
    expect(paths.some((p) => p.includes('Features/Reinscripcion/'))).toBeTrue();
    expect(paths.some((p) => p.includes('/Migrations/'))).toBeFalse();
    const used = selected.reduce((s, f) => s + f.tokens, 0);
    const total = real.reduce((s, f) => s + estimateTokens(f.content), 0);
    expect(used / total).toBeLessThan(0.2);
  });
});
