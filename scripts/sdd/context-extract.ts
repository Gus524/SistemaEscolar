import fs from 'node:fs';
import path from 'node:path';

function main() {
  const args = process.argv.slice(2);
  if (args.length < 2) {
    console.error('Usage: bun run scripts/context-extract.ts <file_path> "<section_header_or_query>"');
    process.exit(1);
  }

  const [filePath, query] = args;
  const absolutePath = path.isAbsolute(filePath) ? filePath : path.resolve(process.cwd(), filePath);

  if (!fs.existsSync(absolutePath)) {
    console.error(`ERROR: File does not exist: ${filePath}`);
    process.exit(1);
  }

  const content = fs.readFileSync(absolutePath, 'utf8');
  const lines = content.split('\n');
  
  let inSection = false;
  const extractedLines: string[] = [];
  const normalizedQuery = query.toLowerCase().replace(/#/g, '').trim();

  for (const line of lines) {
    if (line.startsWith('#')) {
      const headerText = line.replace(/#/g, '').trim().toLowerCase();
      if (headerText.includes(normalizedQuery)) {
        inSection = true;
      } else if (inSection) {
        // Encontramos el siguiente header, salimos de la sección
        break;
      }
    }
    
    if (inSection) {
      extractedLines.push(line);
    }
  }

  if (extractedLines.length === 0) {
    console.error(`ERROR: Section matching '${query}' not found in ${filePath}`);
    process.exit(1);
  }

  console.log(extractedLines.join('\n'));
  process.exit(0);
}

main();
