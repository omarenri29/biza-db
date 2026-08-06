export { PrismaClient, Prisma } from "./generated/client/index.js";
export type {
  Payment,
  RenewalReminder,
  PhoneOtp,
  BannedPhone,
  AppLog,
} from "./generated/client/index.js";

export { createPrismaClient, getPrisma } from "./client.js";
export { purgeOldLogs, LOG_RETENTION_DAYS } from "./purge-logs.js";
