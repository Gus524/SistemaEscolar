import fs from 'node:fs';
import path from 'node:path';
import { readActiveSpec } from './spec-init';

function main() {
  const args = process.argv.slice(2);
  const chunkArg = args.find(a => a.startsWith('--chunk='))?.split('=')[1];
  const filesArg = args.find(a => a.startsWith('--files='))?.split('=')[1];

  const filesList: string[] = [];

  if (filesArg) {
    filesList.push(...filesArg.split(',').map(f => f.trim()).filter(Boolean));
  }

  for (const arg of args) {
    if (!arg.startsWith('--') && arg.trim().length > 0) {
      filesList.push(arg.trim());
    }
  }

  if (!chunkArg || filesList.length === 0) {
    console.error("Usage: bun scripts/sdd/manifest-create.ts --chunk=<chunk-id> --files=\"file1,file2\"");
    process.exit(1);
  }

  const spec = readActiveSpec();
  if (!spec) {
    console.error("ERROR: No active spec found in .sdd/active_spec.json. Run 'bun run spec:init' first.");
    process.exit(1);
  }

  const specDir = path.resolve(process.cwd(), spec.spec_dir);
  const manifestsDir = path.resolve(specDir, 'manifests');
  if (!fs.existsSync(manifestsDir)) {
    fs.mkdirSync(manifestsDir, { recursive: true });
  }

  const manifestPath = path.join(manifestsDir, `manifest-${chunkArg.toLowerCase()}.txt`);

  const validatedFiles: string[] = [];
  for (const file of filesList) {
    const absPath = path.isAbsolute(file) ? file : path.resolve(process.cwd(), file);
    if (!fs.existsSync(absPath)) {
      console.warn(`WARNING: File '${file}' does not exist on disk. Including in manifest.`);
    }
    const relPath = path.isAbsolute(file) ? path.relative(process.cwd(), file) : file;
    validatedFiles.push(relPath);
  }

  const header = `# GENERATED_BY_MANIFEST_CREATE_CLI | Chunk: ${chunkArg} | ${new Date().toISOString()}\n`;
  fs.writeFileSync(manifestPath, header + validatedFiles.join('\n') + '\n', 'utf8');

  const relManifestPath = path.relative(process.cwd(), manifestPath);
  console.log(relManifestPath);
}

if (import.meta.main) {
  main();
}
