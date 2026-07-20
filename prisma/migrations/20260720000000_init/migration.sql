-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateTable
CREATE TABLE "payments" (
    "id" TEXT NOT NULL,
    "payment_id" TEXT NOT NULL,
    "user_phone" TEXT NOT NULL,
    "product_id" TEXT,
    "account_status" TEXT NOT NULL,
    "meta" JSONB,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "payments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "renewal_reminders" (
    "id" TEXT NOT NULL,
    "username" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "first_sent" TIMESTAMP(3) NOT NULL,
    "last_sent" TIMESTAMP(3) NOT NULL,
    "total_sent" INTEGER NOT NULL DEFAULT 1,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "renewal_reminders_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "phone_otps" (
    "id" TEXT NOT NULL,
    "phone" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "sent_at" TIMESTAMP(3) NOT NULL,
    "expires_at" TIMESTAMP(3) NOT NULL,
    "attempts" INTEGER NOT NULL DEFAULT 0,
    "verified" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "phone_otps_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "app_logs" (
    "id" BIGSERIAL NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "source" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "level" TEXT NOT NULL DEFAULT 'info',
    "component" TEXT NOT NULL,
    "user_id" TEXT,
    "event" TEXT,
    "message" TEXT NOT NULL,
    "meta" JSONB,

    CONSTRAINT "app_logs_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "payments_payment_id_key" ON "payments"("payment_id");

-- CreateIndex
CREATE INDEX "payments_user_phone_idx" ON "payments"("user_phone");

-- CreateIndex
CREATE INDEX "payments_account_status_idx" ON "payments"("account_status");

-- CreateIndex
CREATE INDEX "renewal_reminders_username_idx" ON "renewal_reminders"("username");

-- CreateIndex
CREATE UNIQUE INDEX "renewal_reminders_username_type_key" ON "renewal_reminders"("username", "type");

-- CreateIndex
CREATE UNIQUE INDEX "phone_otps_phone_key" ON "phone_otps"("phone");

-- CreateIndex
CREATE INDEX "phone_otps_expires_at_idx" ON "phone_otps"("expires_at");

-- CreateIndex
CREATE INDEX "app_logs_created_at_idx" ON "app_logs"("created_at" DESC);

-- CreateIndex
CREATE INDEX "app_logs_user_id_idx" ON "app_logs"("user_id");

-- CreateIndex
CREATE INDEX "app_logs_category_created_at_idx" ON "app_logs"("category", "created_at" DESC);

-- CreateIndex
CREATE INDEX "app_logs_level_created_at_idx" ON "app_logs"("level", "created_at" DESC);
