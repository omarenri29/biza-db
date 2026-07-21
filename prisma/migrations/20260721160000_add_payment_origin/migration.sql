-- AlterTable
ALTER TABLE "app"."payments" ADD COLUMN "origin" TEXT;

-- CreateIndex
CREATE INDEX "payments_origin_idx" ON "app"."payments"("origin");
