-- CreateTable
CREATE TABLE `customers` (
    `customer_id` BIGINT NOT NULL AUTO_INCREMENT,
    `customer_name` VARCHAR(100) NOT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `customers_customer_name_key`(`customer_name`),
    PRIMARY KEY (`customer_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `users` (
    `user_id` BIGINT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `email` VARCHAR(191) NOT NULL,
    `password_hash` VARCHAR(191) NOT NULL,
    `role` ENUM('ADMIN', 'SENIOR_ENGINEER', 'JUNIOR_ENGINEER', 'STAFF') NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `users_email_key`(`email`),
    PRIMARY KEY (`user_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_work_status` (
    `work_status_id` INTEGER NOT NULL AUTO_INCREMENT,
    `work_status_code` VARCHAR(50) NOT NULL,
    `work_status_name` VARCHAR(100) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `job_work_status_work_status_code_key`(`work_status_code`),
    PRIMARY KEY (`work_status_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_report_status` (
    `report_status_id` INTEGER NOT NULL AUTO_INCREMENT,
    `report_status_code` VARCHAR(50) NOT NULL,
    `report_status_name` VARCHAR(100) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `job_report_status_report_status_code_key`(`report_status_code`),
    PRIMARY KEY (`report_status_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `power_plant_type` (
    `power_plant_type_id` INTEGER NOT NULL AUTO_INCREMENT,
    `power_plant_type_code` VARCHAR(50) NOT NULL,
    `power_plant_type_name` VARCHAR(100) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `power_plant_type_power_plant_type_code_key`(`power_plant_type_code`),
    PRIMARY KEY (`power_plant_type_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `planned_tests` (
    `planned_test_id` INTEGER NOT NULL AUTO_INCREMENT,
    `planned_test_code` VARCHAR(50) NOT NULL,
    `planned_test_name` VARCHAR(150) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `planned_tests_planned_test_code_key`(`planned_test_code`),
    PRIMARY KEY (`planned_test_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `transport_mode` (
    `transport_mode_id` INTEGER NOT NULL AUTO_INCREMENT,
    `transport_mode_code` VARCHAR(50) NOT NULL,
    `transport_mode_name` VARCHAR(150) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `transport_mode_transport_mode_code_key`(`transport_mode_code`),
    PRIMARY KEY (`transport_mode_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `vehicle_details` (
    `vehicle_detail_id` INTEGER NOT NULL AUTO_INCREMENT,
    `vehicle_rta_number` VARCHAR(50) NOT NULL,
    `vehicle_detail_name` VARCHAR(150) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `vehicle_details_vehicle_rta_number_key`(`vehicle_rta_number`),
    PRIMARY KEY (`vehicle_detail_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `driver_accompanied` (
    `driver_accompanied_id` INTEGER NOT NULL AUTO_INCREMENT,
    `driver_accompanied_code` VARCHAR(50) NOT NULL,
    `driver_accompanied_name` VARCHAR(100) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `driver_accompanied_driver_accompanied_code_key`(`driver_accompanied_code`),
    PRIMARY KEY (`driver_accompanied_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `expense_type` (
    `expense_type_id` INTEGER NOT NULL AUTO_INCREMENT,
    `expense_type_code` VARCHAR(50) NOT NULL,
    `expense_type_name` VARCHAR(150) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `expense_type_expense_type_code_key`(`expense_type_code`),
    PRIMARY KEY (`expense_type_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `expense_payment_status` (
    `expense_payment_status_id` INTEGER NOT NULL AUTO_INCREMENT,
    `expense_payment_status_code` VARCHAR(50) NOT NULL,
    `expense_payment_status_name` VARCHAR(100) NOT NULL,
    `status_order` INTEGER NOT NULL,
    `is_active` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `expense_payment_status_expense_payment_status_code_key`(`expense_payment_status_code`),
    PRIMARY KEY (`expense_payment_status_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `jobs` (
    `job_id` BIGINT NOT NULL AUTO_INCREMENT,
    `job_no` INTEGER NOT NULL,
    `customer_id` BIGINT NOT NULL,
    `job_type` VARCHAR(100) NOT NULL,
    `job_site` VARCHAR(100) NOT NULL,
    `job_state` VARCHAR(100) NOT NULL,
    `job_country` VARCHAR(100) NOT NULL,
    `transport_mode_id` INTEGER NOT NULL,
    `vehicle_detail_id` INTEGER NULL,
    `driver_accompanied_id` INTEGER NULL,
    `power_plant_type_id` INTEGER NULL,
    `job_activity` VARCHAR(500) NULL,
    `job_work_status_id` INTEGER NOT NULL,
    `job_report_status_id` INTEGER NOT NULL,
    `job_start_date` DATETIME(3) NOT NULL,
    `job_end_date` DATETIME(3) NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `jobs_job_no_key`(`job_no`),
    INDEX `idx_jobs_customer`(`customer_id`),
    INDEX `idx_jobs_work_status`(`job_work_status_id`),
    INDEX `idx_jobs_report_status`(`job_report_status_id`),
    PRIMARY KEY (`job_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_engineers` (
    `job_no` INTEGER NOT NULL,
    `engineer_id` BIGINT NOT NULL,

    PRIMARY KEY (`job_no`, `engineer_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_planned_tests` (
    `job_no` INTEGER NOT NULL,
    `planned_test_id` INTEGER NOT NULL,

    PRIMARY KEY (`job_no`, `planned_test_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_documents` (
    `document_id` BIGINT NOT NULL AUTO_INCREMENT,
    `job_no` INTEGER NOT NULL,
    `document_type` VARCHAR(50) NOT NULL,
    `file_name` VARCHAR(255) NULL,
    `file_path` VARCHAR(500) NULL,
    `uploaded_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`document_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_expenses` (
    `expense_id` BIGINT NOT NULL AUTO_INCREMENT,
    `job_no` INTEGER NOT NULL,
    `expense_type_id` INTEGER NOT NULL,
    `expense_payment_status_id` INTEGER NOT NULL,
    `expense_amount` DECIMAL(10, 2) NULL,
    `expense_date` DATETIME(3) NULL,
    `expense_submitted_by_engineer_id` BIGINT NOT NULL,
    `expense_docs` LONGBLOB NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `idx_job_expenses_job_no`(`job_no`),
    INDEX `idx_job_expenses_status`(`expense_payment_status_id`),
    PRIMARY KEY (`expense_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_expense_engineers` (
    `expense_id` BIGINT NOT NULL,
    `engineer_id` BIGINT NOT NULL,

    PRIMARY KEY (`expense_id`, `engineer_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_financials` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `jobId` BIGINT NOT NULL,
    `invoiceNumber` VARCHAR(191) NOT NULL,
    `invoiceDate` DATETIME(3) NOT NULL,
    `paymentDueDate` DATETIME(3) NOT NULL,
    `paymentDate` DATETIME(3) NULL,
    `netAmount` DECIMAL(10, 2) NOT NULL,
    `gstAmount` DECIMAL(10, 2) NOT NULL,
    `grossAmount` DECIMAL(10, 2) NOT NULL,
    `paymentStatus` ENUM('Pending', 'Paid', 'Overdue') NOT NULL,

    UNIQUE INDEX `job_financials_jobId_key`(`jobId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `assets` (
    `asset_number` VARCHAR(191) NOT NULL,
    `asset_type` VARCHAR(191) NOT NULL,
    `status` ENUM('Available', 'InUse') NOT NULL,
    `current_location` VARCHAR(191) NOT NULL,
    `job_id` BIGINT NULL,

    PRIMARY KEY (`asset_number`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `audit_log` (
    `audit_id` BIGINT NOT NULL AUTO_INCREMENT,
    `table_name` VARCHAR(64) NOT NULL,
    `operation` VARCHAR(191) NOT NULL,
    `business_key` VARCHAR(100) NULL,
    `record_pk` VARCHAR(100) NULL,
    `old_data` JSON NULL,
    `new_data` JSON NULL,
    `changed_by` VARCHAR(100) NOT NULL,
    `changed_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `idx_audit_table`(`table_name`),
    INDEX `idx_audit_business_key`(`business_key`),
    INDEX `idx_audit_changed_at`(`changed_at`),
    PRIMARY KEY (`audit_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `entity_history` (
    `history_id` BIGINT NOT NULL AUTO_INCREMENT,
    `table_name` VARCHAR(64) NOT NULL,
    `business_key` VARCHAR(100) NULL,
    `record_pk` VARCHAR(100) NOT NULL,
    `snapshot_data` JSON NOT NULL,
    `operation` VARCHAR(191) NOT NULL,
    `changed_by` VARCHAR(100) NOT NULL,
    `changed_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `idx_history_table`(`table_name`),
    INDEX `idx_history_business_key`(`business_key`),
    INDEX `idx_history_changed_at`(`changed_at`),
    PRIMARY KEY (`history_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `jobs` ADD CONSTRAINT `jobs_customer_id_fkey` FOREIGN KEY (`customer_id`) REFERENCES `customers`(`customer_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `jobs` ADD CONSTRAINT `jobs_transport_mode_id_fkey` FOREIGN KEY (`transport_mode_id`) REFERENCES `transport_mode`(`transport_mode_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `jobs` ADD CONSTRAINT `jobs_vehicle_detail_id_fkey` FOREIGN KEY (`vehicle_detail_id`) REFERENCES `vehicle_details`(`vehicle_detail_id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `jobs` ADD CONSTRAINT `jobs_driver_accompanied_id_fkey` FOREIGN KEY (`driver_accompanied_id`) REFERENCES `driver_accompanied`(`driver_accompanied_id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `jobs` ADD CONSTRAINT `jobs_power_plant_type_id_fkey` FOREIGN KEY (`power_plant_type_id`) REFERENCES `power_plant_type`(`power_plant_type_id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `jobs` ADD CONSTRAINT `jobs_job_work_status_id_fkey` FOREIGN KEY (`job_work_status_id`) REFERENCES `job_work_status`(`work_status_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `jobs` ADD CONSTRAINT `jobs_job_report_status_id_fkey` FOREIGN KEY (`job_report_status_id`) REFERENCES `job_report_status`(`report_status_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_engineers` ADD CONSTRAINT `job_engineers_job_no_fkey` FOREIGN KEY (`job_no`) REFERENCES `jobs`(`job_no`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_engineers` ADD CONSTRAINT `job_engineers_engineer_id_fkey` FOREIGN KEY (`engineer_id`) REFERENCES `users`(`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_planned_tests` ADD CONSTRAINT `job_planned_tests_job_no_fkey` FOREIGN KEY (`job_no`) REFERENCES `jobs`(`job_no`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_planned_tests` ADD CONSTRAINT `job_planned_tests_planned_test_id_fkey` FOREIGN KEY (`planned_test_id`) REFERENCES `planned_tests`(`planned_test_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_documents` ADD CONSTRAINT `job_documents_job_no_fkey` FOREIGN KEY (`job_no`) REFERENCES `jobs`(`job_no`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_expenses` ADD CONSTRAINT `job_expenses_job_no_fkey` FOREIGN KEY (`job_no`) REFERENCES `jobs`(`job_no`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_expenses` ADD CONSTRAINT `job_expenses_expense_type_id_fkey` FOREIGN KEY (`expense_type_id`) REFERENCES `expense_type`(`expense_type_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_expenses` ADD CONSTRAINT `job_expenses_expense_payment_status_id_fkey` FOREIGN KEY (`expense_payment_status_id`) REFERENCES `expense_payment_status`(`expense_payment_status_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_expenses` ADD CONSTRAINT `job_expenses_expense_submitted_by_engineer_id_fkey` FOREIGN KEY (`expense_submitted_by_engineer_id`) REFERENCES `users`(`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_expense_engineers` ADD CONSTRAINT `job_expense_engineers_expense_id_fkey` FOREIGN KEY (`expense_id`) REFERENCES `job_expenses`(`expense_id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_expense_engineers` ADD CONSTRAINT `job_expense_engineers_engineer_id_fkey` FOREIGN KEY (`engineer_id`) REFERENCES `users`(`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_financials` ADD CONSTRAINT `job_financials_jobId_fkey` FOREIGN KEY (`jobId`) REFERENCES `jobs`(`job_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `assets` ADD CONSTRAINT `assets_job_id_fkey` FOREIGN KEY (`job_id`) REFERENCES `jobs`(`job_id`) ON DELETE SET NULL ON UPDATE CASCADE;
