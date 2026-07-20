import { getPrisma } from "./client.js";

export const LOG_RETENTION_DAYS = 30;

/**
 * Deletes app_logs older than `days` (default 30).
 * Returns the number of deleted rows.
 */
export async function purgeOldLogs(days: number = LOG_RETENTION_DAYS): Promise<number> {
  const prisma = getPrisma();
  const cutoff = new Date(Date.now() - days * 24 * 60 * 60 * 1000);

  const result = await prisma.appLog.deleteMany({
    where: { createdAt: { lt: cutoff } },
  });

  return result.count;
}
