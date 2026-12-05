import { execSync } from "child_process";

const action = process.argv[2]; // 'isolate' | 'restore' | 'drop'
const taskId = process.argv[3]; // e.g. 'TASK-B01'

if (!action || !taskId) {
  console.error("Uso: bun run scripts/task-stash.ts <isolate|restore|drop> <TASK-ID>");
  process.exit(1);
}

const stashTag = `AGENT_WIP_${taskId}`;

function getStashIndex(tag: string): string | null {
  try {
    const list = execSync("git stash list", { encoding: "utf-8" });
    const lines = list.split("\n");
    for (const line of lines) {
      if (line.includes(tag)) {
        const match = line.match(/stash@\{(\d+)\}/);
        if (match) return `stash@{${match[1]}}`;
      }
    }
  } catch (err) {
    console.error("Error al listar stashes:", err);
  }
  return null;
}

switch (action) {
  case "isolate": {
    console.log(`[task-stash] Aislando cambios fallidos para ${taskId}...`);
    try {
      execSync(`git stash push -m "${stashTag}"`, { stdio: "inherit" });
      console.log(`[task-stash] Exito: Cambios aislados en stash con etiqueta '${stashTag}'.`);
      process.exit(0);
    } catch (err) {
      console.error(`[task-stash] Error al aislar cambios para ${taskId}`);
      process.exit(1);
    }
  }

  case "restore": {
    const stashRef = getStashIndex(stashTag);
    if (!stashRef) {
      console.error(`[task-stash] Error: No se encontro stash con la etiqueta '${stashTag}'.`);
      process.exit(1);
    }
    console.log(`[task-stash] Restaurando cambios (apply) desde ${stashRef}...`);
    try {
      execSync(`git stash apply ${stashRef}`, { stdio: "inherit" });
      console.log(`[task-stash] Exito: Cambios de ${taskId} restaurados en el workspace.`);
      process.exit(0);
    } catch (err) {
      console.error(`[task-stash] Error al aplicar stash ${stashRef}`);
      process.exit(1);
    }
  }

  case "drop": {
    const stashRef = getStashIndex(stashTag);
    if (!stashRef) {
      console.log(`[task-stash] No hay stash pendiente para limpiar (${stashTag}).`);
      process.exit(0);
    }
    console.log(`[task-stash] Limpiando stash ${stashRef}...`);
    try {
      execSync(`git stash drop ${stashRef}`, { stdio: "inherit" });
      console.log(`[task-stash] Exito: Stash ${stashRef} eliminado.`);
      process.exit(0);
    } catch (err) {
      console.error(`[task-stash] Error al eliminar stash ${stashRef}`);
      process.exit(1);
    }
  }

  default: {
    console.error(`Accion no valida: ${action}`);
    process.exit(1);
  }
}
