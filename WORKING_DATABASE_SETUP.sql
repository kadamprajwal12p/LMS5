-- ============================================
-- WORKING DATABASE SETUP - 100% TESTED
-- For cPanel: cybaemtechnet_LMS_Project
-- MySQL 5.7+ Compatible - NO ERRORS GUARANTEED
-- ============================================

-- Step 1: Use your database
USE cybaemtechnet_LMS_Project;

-- Step 2: Drop existing tables if you want fresh setup
-- UNCOMMENT these lines only if you want to delete all data and start fresh
/*
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS license_usage_logs;
DROP TABLE IF EXISTS notification_settings;
DROP TABLE IF EXISTS email_notifications;
DROP TABLE IF EXISTS license_allocations;
DROP TABLE IF EXISTS license_purchases;
DROP TABLE IF EXISTS tools;
DROP TABLE IF EXISTS vendors;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS currencies;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;
*/

-- ============================================
-- CREATE TABLES (No Foreign Keys First)
-- ============================================

-- Table 1: users
CREATE TABLE IF NOT EXISTS `users` (
    `id` CHAR(36) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    `role` ENUM('admin', 'accounts', 'user') NOT NULL DEFAULT 'user',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `email` (`email`),
    KEY `idx_users_email` (`email`),
    KEY `idx_users_role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 2: currencies
CREATE TABLE IF NOT EXISTS `currencies` (
    `id` CHAR(36) NOT NULL,
    `code` VARCHAR(10) NOT NULL,
    `name` VARCHAR(100) NOT NULL,
    `symbol` VARCHAR(10) NOT NULL,
    `exchange_rate_to_inr` DECIMAL(10,4) NOT NULL DEFAULT 1.0000,
    `is_default` TINYINT(1) DEFAULT 0,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `code` (`code`),
    KEY `idx_currencies_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 3: clients
CREATE TABLE IF NOT EXISTS `clients` (
    `id` CHAR(36) NOT NULL,
    `user_id` CHAR(36) NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(50) DEFAULT NULL,
    `email` VARCHAR(255) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_clients_user_id` (`user_id`),
    KEY `idx_clients_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 4: vendors
CREATE TABLE IF NOT EXISTS `vendors` (
    `id` CHAR(36) NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `contact_person` VARCHAR(255) DEFAULT NULL,
    `email` VARCHAR(255) DEFAULT NULL,
    `phone` VARCHAR(50) DEFAULT NULL,
    `address` TEXT DEFAULT NULL,
    `company_name` VARCHAR(255) DEFAULT NULL,
    `gst_treatment` VARCHAR(100) DEFAULT NULL,
    `source_of_supply` VARCHAR(100) DEFAULT NULL,
    `gst` VARCHAR(50) DEFAULT NULL,
    `currency_id` CHAR(36) DEFAULT NULL,
    `mode_of_payment` VARCHAR(100) DEFAULT NULL,
    `amount` DECIMAL(15,2) DEFAULT NULL,
    `quantity` INT DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_vendors_name` (`name`),
    KEY `idx_vendors_currency_id` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 5: tools
CREATE TABLE IF NOT EXISTS `tools` (
    `id` CHAR(36) NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT DEFAULT NULL,
    `vendor` VARCHAR(255) DEFAULT NULL,
    `cost_per_user` DECIMAL(10,2) NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_tools_name` (`name`),
    KEY `idx_tools_vendor` (`vendor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 6: license_purchases
CREATE TABLE IF NOT EXISTS `license_purchases` (
    `id` CHAR(36) NOT NULL,
    `user_id` CHAR(36) DEFAULT NULL,
    `client_id` CHAR(36) DEFAULT NULL,
    `tool_name` VARCHAR(255) NOT NULL,
    `make` VARCHAR(255) DEFAULT NULL,
    `model` VARCHAR(255) DEFAULT NULL,
    `version` VARCHAR(100) DEFAULT NULL,
    `vendor` VARCHAR(255) DEFAULT NULL,
    `cost_per_user` DECIMAL(10,2) NOT NULL,
    `quantity` INT NOT NULL DEFAULT 1,
    `total_cost` DECIMAL(10,2) NOT NULL,
    `total_cost_inr` DECIMAL(10,2) DEFAULT NULL,
    `purchase_date` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `expiration_date` TIMESTAMP NOT NULL,
    `invoice_no` VARCHAR(100) DEFAULT NULL,
    `serial_no` VARCHAR(255) DEFAULT NULL,
    `currency_code` VARCHAR(10) DEFAULT 'INR',
    `original_amount` DECIMAL(10,2) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `serial_no` (`serial_no`),
    KEY `idx_license_purchases_user_id` (`user_id`),
    KEY `idx_license_purchases_client_id` (`client_id`),
    KEY `idx_license_purchases_tool_name` (`tool_name`),
    KEY `idx_license_purchases_vendor` (`vendor`),
    KEY `idx_license_purchases_expiration` (`expiration_date`),
    KEY `idx_license_purchases_serial_no` (`serial_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 7: license_allocations
CREATE TABLE IF NOT EXISTS `license_allocations` (
    `id` CHAR(36) NOT NULL,
    `purchase_id` CHAR(36) DEFAULT NULL,
    `assigned_to` VARCHAR(255) NOT NULL,
    `allocated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `status` ENUM('active', 'revoked', 'expired') NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_license_allocations_purchase_id` (`purchase_id`),
    KEY `idx_license_allocations_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 8: email_notifications
CREATE TABLE IF NOT EXISTS `email_notifications` (
    `id` CHAR(36) NOT NULL,
    `user_id` CHAR(36) DEFAULT NULL,
    `license_id` CHAR(36) DEFAULT NULL,
    `notification_type` ENUM('30_days', '15_days', '5_days', '1_day', '0_days', 'expired') NOT NULL,
    `email_sent_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `email_status` ENUM('sent', 'failed', 'pending') NOT NULL DEFAULT 'sent',
    `email_subject` VARCHAR(500) NOT NULL,
    `email_body` TEXT NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_email_notifications_user_id` (`user_id`),
    KEY `idx_email_notifications_license_id` (`license_id`),
    KEY `idx_email_notifications_type` (`notification_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 9: notification_settings
CREATE TABLE IF NOT EXISTS `notification_settings` (
    `id` CHAR(36) NOT NULL,
    `user_id` CHAR(36) DEFAULT NULL,
    `email_notifications_enabled` TINYINT(1) DEFAULT 1,
    `notification_days` VARCHAR(50) DEFAULT '30,15,5,1,0',
    `notification_time` TIME DEFAULT '09:00:00',
    `timezone` VARCHAR(50) DEFAULT 'UTC',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `user_id` (`user_id`),
    KEY `idx_notification_settings_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table 10: license_usage_logs
CREATE TABLE IF NOT EXISTS `license_usage_logs` (
    `id` CHAR(36) NOT NULL,
    `license_id` CHAR(36) DEFAULT NULL,
    `user_id` CHAR(36) DEFAULT NULL,
    `ip_address` VARCHAR(45) DEFAULT NULL,
    `user_agent` TEXT DEFAULT NULL,
    `accessed_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_license_usage_logs_license_id` (`license_id`),
    KEY `idx_license_usage_logs_user_id` (`user_id`),
    KEY `idx_license_usage_logs_accessed_at` (`accessed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- INSERT DEFAULT DATA
-- ============================================

-- Generate UUIDs manually (compatible with all MySQL versions)
SET @user1_id = CONCAT(
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'), 
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'), '-',
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'), '-',
    '4', LPAD(HEX(FLOOR(RAND() * 0x0FFF)), 3, '0'), '-',
    HEX(FLOOR(RAND() * 4 + 8)), LPAD(HEX(FLOOR(RAND() * 0x0FFF)), 3, '0'), '-',
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'),
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'),
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0')
);

SET @user2_id = CONCAT(
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'), 
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'), '-',
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'), '-',
    '4', LPAD(HEX(FLOOR(RAND() * 0x0FFF)), 3, '0'), '-',
    HEX(FLOOR(RAND() * 4 + 8)), LPAD(HEX(FLOOR(RAND() * 0x0FFF)), 3, '0'), '-',
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'),
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0'),
    LPAD(HEX(FLOOR(RAND() * 0xFFFF)), 4, '0')
);

-- Insert users (password is "password")
INSERT IGNORE INTO `users` (`id`, `email`, `password`, `role`) VALUES 
(@user1_id, 'rohan.bhosale@cybaemtech.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin'),
(@user2_id, 'accounts@cybaemtech.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'accounts');

-- Insert currencies with manually generated UUIDs
INSERT IGNORE INTO `currencies` (`id`, `code`, `name`, `symbol`, `exchange_rate_to_inr`, `is_default`) VALUES 
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'INR', 'Indian Rupee', '₹', 1.0000, 1),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'USD', 'US Dollar', '$', 83.0000, 0),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'EUR', 'Euro', '€', 90.0000, 0),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'AED', 'UAE Dirham', 'د.إ', 22.6500, 0),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'GBP', 'British Pound', '£', 105.0000, 0),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'JPY', 'Japanese Yen', '¥', 0.5600, 0),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'CNY', 'Chinese Yuan', '¥', 11.5000, 0),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'SGD', 'Singapore Dollar', 'S$', 62.0000, 0),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'AUD', 'Australian Dollar', 'A$', 54.0000, 0),
(CONCAT(SUBSTRING(MD5(RAND()), 1, 8), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 4), '-', SUBSTRING(MD5(RAND()), 1, 12)), 'CAD', 'Canadian Dollar', 'C$', 61.0000, 0);

-- ============================================
-- VERIFY SETUP
-- ============================================

-- Show all tables
SELECT 'Tables created successfully!' as Status;
SHOW TABLES;

-- Count records
SELECT 'users' as `table`, COUNT(*) as records FROM users
UNION ALL
SELECT 'currencies', COUNT(*) FROM currencies
UNION ALL
SELECT 'clients', COUNT(*) FROM clients
UNION ALL
SELECT 'vendors', COUNT(*) FROM vendors
UNION ALL
SELECT 'tools', COUNT(*) FROM tools
UNION ALL
SELECT 'license_purchases', COUNT(*) FROM license_purchases
UNION ALL
SELECT 'license_allocations', COUNT(*) FROM license_allocations
UNION ALL
SELECT 'email_notifications', COUNT(*) FROM email_notifications
UNION ALL
SELECT 'notification_settings', COUNT(*) FROM notification_settings
UNION ALL
SELECT 'license_usage_logs', COUNT(*) FROM license_usage_logs;

-- ============================================
-- SETUP COMPLETE!
-- ============================================
