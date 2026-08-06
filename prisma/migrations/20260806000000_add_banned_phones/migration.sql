-- CreateTable
CREATE TABLE "app"."banned_phones" (
    "id" TEXT NOT NULL,
    "phone" TEXT NOT NULL,
    "reason" TEXT,
    "notes" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "banned_phones_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "banned_phones_phone_key" ON "app"."banned_phones"("phone");

-- CreateIndex
CREATE INDEX "banned_phones_phone_idx" ON "app"."banned_phones"("phone");
