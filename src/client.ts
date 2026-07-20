import { PrismaClient } from "./generated/client/index.js";

declare global {
  // eslint-disable-next-line no-var
  var __bizaPrisma: PrismaClient | undefined;
}

export function createPrismaClient(databaseUrl?: string): PrismaClient {
  return new PrismaClient(
    databaseUrl
      ? { datasources: { db: { url: databaseUrl } } }
      : undefined
  );
}

/** Shared singleton — safe for long-running Node services. */
export function getPrisma(): PrismaClient {
  if (!globalThis.__bizaPrisma) {
    globalThis.__bizaPrisma = createPrismaClient();
  }
  return globalThis.__bizaPrisma;
}
