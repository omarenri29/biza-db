import { purgeOldLogs, LOG_RETENTION_DAYS } from "../purge-logs.js";
import { getPrisma } from "../client.js";

async function main() {
  const deleted = await purgeOldLogs(LOG_RETENTION_DAYS);
  console.log(`Purged ${deleted} log row(s) older than ${LOG_RETENTION_DAYS} days`);
}

main()
  .catch((err) => {
    console.error(err);
    process.exit(1);
  })
  .finally(async () => {
    await getPrisma().$disconnect();
  });
