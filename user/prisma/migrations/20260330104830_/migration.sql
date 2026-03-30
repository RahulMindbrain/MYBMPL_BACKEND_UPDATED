/*
  Warnings:

  - A unique constraint covering the columns `[user_id,generateIncomeId]` on the table `system_income` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `netincome` to the `income_history` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE `config_table` ADD COLUMN `deliveryCharge` DECIMAL(18, 3) NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE `income_history` ADD COLUMN `netincome` DECIMAL(18, 3) NOT NULL;

-- AlterTable
ALTER TABLE `order_address` ADD COLUMN `type` VARCHAR(191) NOT NULL DEFAULT 'Home',
    MODIFY `country` VARCHAR(191) NOT NULL DEFAULT 'India';

-- AlterTable
ALTER TABLE `user_addresses` ADD COLUMN `type` VARCHAR(191) NOT NULL DEFAULT 'Home';

-- CreateTable
CREATE TABLE `order_status_logs` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `orderId` INTEGER NOT NULL,
    `status` ENUM('PENDING', 'CONFIRMED', 'PACKAGING', 'SHIPPING', 'READY_FOR_DELIVERY', 'DELIVERED', 'CANCELLED') NOT NULL,
    `message` TEXT NOT NULL,
    `createdBy` VARCHAR(191) NULL DEFAULT 'System',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `order_status_logs_orderId_idx`(`orderId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateIndex
CREATE UNIQUE INDEX `system_income_user_id_generateIncomeId_key` ON `system_income`(`user_id`, `generateIncomeId`);

-- AddForeignKey
ALTER TABLE `order_status_logs` ADD CONSTRAINT `order_status_logs_orderId_fkey` FOREIGN KEY (`orderId`) REFERENCES `order_place`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
