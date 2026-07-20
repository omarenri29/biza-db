import { cpSync, rmSync, mkdirSync, existsSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const from = join(root, "src", "generated");
const to = join(root, "dist", "generated");

if (!existsSync(from)) {
  console.error("Missing src/generated — run prisma generate first");
  process.exit(1);
}

rmSync(to, { recursive: true, force: true });
mkdirSync(dirname(to), { recursive: true });
cpSync(from, to, { recursive: true });
console.log("Copied generated Prisma client → dist/generated");
