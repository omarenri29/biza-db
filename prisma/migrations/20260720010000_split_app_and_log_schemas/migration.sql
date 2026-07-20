-- Create dedicated PostgreSQL schemas
CREATE SCHEMA IF NOT EXISTS "app";
CREATE SCHEMA IF NOT EXISTS "log";

-- Move existing tables out of public
ALTER TABLE "public"."payments" SET SCHEMA "app";
ALTER TABLE "public"."renewal_reminders" SET SCHEMA "app";
ALTER TABLE "public"."phone_otps" SET SCHEMA "app";
ALTER TABLE "public"."app_logs" SET SCHEMA "log";
