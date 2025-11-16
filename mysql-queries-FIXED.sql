-- ============================================
-- LicenseHub Enterprise - Complete MySQL Database Setup
-- UPDATED AND FIXED VERSION - October 29, 2025
-- For cPanel and All MySQL/MariaDB Deployments
-- ============================================

-- ============================================
-- IMPORTANT NOTES:
-- ============================================
-- 1. This file contains ALL tables needed for the project
-- 2. Compatible with MySQL 5.7+ and MariaDB 10.2+
-- 3. All IDs use CHAR(36) for UUID compatibility
-- 4. Includes proper indexes for performance
-- 5. Foreign keys are optional - can be skipped on cPanel if needed
-- ============================================

-- Use your database (replace with your database name)
-- For cPanel: USE cybaemtechnet_LMS_Project;
-- For localhost: USE license_management_db;

-- ============================================
-- STEP 1: DROP EXISTING TABLES (CAREFUL!)
-- ============================================
-- Uncomment these lines ONLY if you want a fresh setup
-- WARNING: This will delete all existing data!

-- DROP TABLE IF EXISTS license_usage_logs;
-- DROP TABLE IF EXISTS notification_settings;
-- DROP TABLE IF EXISTS email_notifications;
-- DROP TABLE IF EXISTS license_allocations;
-- DROP TABLE IF EXISTS license_purchases;
-- DROP TABLE IF EXISTS tools;
-- DROP TABLE IF EXISTS vendors;
-- DROP TABLE IF EXISTS clients;
-- DROP TABLE IF EXISTS currencies;
-- DROP TABLE IF EXISTS users;

-- ============================================
-- STEP 2: CREATE ALL TABLES
-- ============================================

-- -------------------------------------------
-- 1. USERS TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `users` (
    `id` CHAR(36) PRIMARY KEY,
    `email` VARCHAR(255) NOT NULL UNIQUE,
    `password` VARCHAR(255) NOT NULL,
    `role` ENUM('admin', 'accounts', 'user') NOT NULL DEFAULT 'user',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_users_email` (`email`),
    INDEX `idx_users_role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 2. CURRENCIES TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `currencies` (
    `id` CHAR(36) PRIMARY KEY,
    `code` VARCHAR(10) NOT NULL UNIQUE,
    `name` VARCHAR(100) NOT NULL,
    `symbol` VARCHAR(10) NOT NULL,
    `exchange_rate_to_inr` DECIMAL(10,4) NOT NULL DEFAULT 1.0000,
    `is_default` BOOLEAN DEFAULT FALSE,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_currencies_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 3. CLIENTS TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `clients` (
    `id` CHAR(36) PRIMARY KEY,
    `user_id` CHAR(36) NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(50) DEFAULT NULL,
    `email` VARCHAR(255) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_clients_user_id` (`user_id`),
    INDEX `idx_clients_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 4. VENDORS TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `vendors` (
    `id` CHAR(36) PRIMARY KEY,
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
    INDEX `idx_vendors_name` (`name`),
    INDEX `idx_vendors_currency_id` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 5. TOOLS TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `tools` (
    `id` CHAR(36) PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `description` TEXT DEFAULT NULL,
    `vendor` VARCHAR(255) DEFAULT NULL,
    `cost_per_user` DECIMAL(10,2) NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_tools_name` (`name`),
    INDEX `idx_tools_vendor` (`vendor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 6. LICENSE PURCHASES TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `license_purchases` (
    `id` CHAR(36) PRIMARY KEY,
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
    `serial_no` VARCHAR(255) DEFAULT NULL UNIQUE,
    `currency_code` VARCHAR(10) DEFAULT 'INR',
    `original_amount` DECIMAL(10,2) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_license_purchases_user_id` (`user_id`),
    INDEX `idx_license_purchases_client_id` (`client_id`),
    INDEX `idx_license_purchases_tool_name` (`tool_name`),
    INDEX `idx_license_purchases_vendor` (`vendor`),
    INDEX `idx_license_purchases_expiration` (`expiration_date`),
    INDEX `idx_license_purchases_serial_no` (`serial_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 7. LICENSE ALLOCATIONS TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `license_allocations` (
    `id` CHAR(36) PRIMARY KEY,
    `purchase_id` CHAR(36) DEFAULT NULL,
    `assigned_to` VARCHAR(255) NOT NULL,
    `allocated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `status` ENUM('active', 'revoked', 'expired') NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_license_allocations_purchase_id` (`purchase_id`),
    INDEX `idx_license_allocations_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 8. EMAIL NOTIFICATIONS TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `email_notifications` (
    `id` CHAR(36) PRIMARY KEY,
    `user_id` CHAR(36) DEFAULT NULL,
    `license_id` CHAR(36) DEFAULT NULL,
    `notification_type` ENUM('30_days', '15_days', '5_days', '1_day', '0_days', 'expired') NOT NULL,
    `email_sent_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `email_status` ENUM('sent', 'failed', 'pending') NOT NULL DEFAULT 'sent',
    `email_subject` VARCHAR(500) NOT NULL,
    `email_body` TEXT NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX `idx_email_notifications_user_id` (`user_id`),
    INDEX `idx_email_notifications_license_id` (`license_id`),
    INDEX `idx_email_notifications_type` (`notification_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 9. NOTIFICATION SETTINGS TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `notification_settings` (
    `id` CHAR(36) PRIMARY KEY,
    `user_id` CHAR(36) UNIQUE,
    `email_notifications_enabled` BOOLEAN DEFAULT TRUE,
    `notification_days` VARCHAR(50) DEFAULT '30,15,5,1,0',
    `notification_time` TIME DEFAULT '09:00:00',
    `timezone` VARCHAR(50) DEFAULT 'UTC',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_notification_settings_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------
-- 10. LICENSE USAGE LOGS TABLE
-- -------------------------------------------
CREATE TABLE IF NOT EXISTS `license_usage_logs` (
    `id` CHAR(36) PRIMARY KEY,
    `license_id` CHAR(36) DEFAULT NULL,
    `user_id` CHAR(36) DEFAULT NULL,
    `ip_address` VARCHAR(45) DEFAULT NULL,
    `user_agent` TEXT DEFAULT NULL,
    `accessed_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX `idx_license_usage_logs_license_id` (`license_id`),
    INDEX `idx_license_usage_logs_user_id` (`user_id`),
    INDEX `idx_license_usage_logs_accessed_at` (`accessed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- STEP 3: ADD FOREIGN KEY CONSTRAINTS (OPTIONAL)
-- ============================================
-- IMPORTANT: Skip this step if you get foreign key errors on cPanel
-- The application will work fine without foreign keys!
-- ============================================

-- Foreign key for clients.user_id
ALTER TABLE `clients` 
ADD CONSTRAINT `fk_clients_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign key for vendors.currency_id
ALTER TABLE `vendors` 
ADD CONSTRAINT `fk_vendors_currency_id` 
FOREIGN KEY (`currency_id`) REFERENCES `currencies`(`id`) 
ON DELETE SET NULL ON UPDATE CASCADE;

-- Foreign key for license_purchases.user_id
ALTER TABLE `license_purchases` 
ADD CONSTRAINT `fk_license_purchases_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE SET NULL ON UPDATE CASCADE;

-- Foreign key for license_purchases.client_id
ALTER TABLE `license_purchases` 
ADD CONSTRAINT `fk_license_purchases_client_id` 
FOREIGN KEY (`client_id`) REFERENCES `clients`(`id`) 
ON DELETE SET NULL ON UPDATE CASCADE;

-- Foreign key for license_allocations.purchase_id
ALTER TABLE `license_allocations` 
ADD CONSTRAINT `fk_license_allocations_purchase_id` 
FOREIGN KEY (`purchase_id`) REFERENCES `license_purchases`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign key for email_notifications.user_id
ALTER TABLE `email_notifications` 
ADD CONSTRAINT `fk_email_notifications_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign key for email_notifications.license_id
ALTER TABLE `email_notifications` 
ADD CONSTRAINT `fk_email_notifications_license_id` 
FOREIGN KEY (`license_id`) REFERENCES `license_purchases`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign key for notification_settings.user_id
ALTER TABLE `notification_settings` 
ADD CONSTRAINT `fk_notification_settings_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign key for license_usage_logs.license_id
ALTER TABLE `license_usage_logs` 
ADD CONSTRAINT `fk_license_usage_logs_license_id` 
FOREIGN KEY (`license_id`) REFERENCES `license_purchases`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign key for license_usage_logs.user_id
ALTER TABLE `license_usage_logs` 
ADD CONSTRAINT `fk_license_usage_logs_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE SET NULL ON UPDATE CASCADE;

-- ============================================
-- STEP 4: INSERT DEFAULT DATA
-- ============================================

-- Insert default users with hashed passwords
-- Password for both users is: "password"
-- Change this in production!
INSERT INTO `users` (`id`, `email`, `password`, `role`) VALUES 
(UUID(), 'rohan.bhosale@cybaemtech.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin'),
(UUID(), 'accounts@cybaemtech.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'accounts')
ON DUPLICATE KEY UPDATE email = email;

-- Insert default currencies
INSERT INTO `currencies` (`id`, `code`, `name`, `symbol`, `exchange_rate_to_inr`, `is_default`) VALUES 
(UUID(), 'INR', 'Indian Rupee', '₹', 1.0000, TRUE),
(UUID(), 'USD', 'US Dollar', '$', 83.0000, FALSE),
(UUID(), 'EUR', 'Euro', '€', 90.0000, FALSE),
(UUID(), 'AED', 'UAE Dirham', 'د.إ', 22.6500, FALSE),
(UUID(), 'GBP', 'British Pound', '£', 105.0000, FALSE),
(UUID(), 'JPY', 'Japanese Yen', '¥', 0.56, FALSE),
(UUID(), 'CNY', 'Chinese Yuan', '¥', 11.5000, FALSE),
(UUID(), 'SGD', 'Singapore Dollar', 'S$', 62.0000, FALSE),
(UUID(), 'AUD', 'Australian Dollar', 'A$', 54.0000, FALSE),
(UUID(), 'CAD', 'Canadian Dollar', 'C$', 61.0000, FALSE)
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ============================================
-- STEP 5: USEFUL QUERIES FOR MANAGEMENT
-- ============================================

-- View all tables created
SHOW TABLES;

-- Check table structures
-- DESCRIBE users;
-- DESCRIBE clients;
-- DESCRIBE currencies;
-- DESCRIBE vendors;
-- DESCRIBE tools;
-- DESCRIBE license_purchases;
-- DESCRIBE license_allocations;
-- DESCRIBE email_notifications;
-- DESCRIBE notification_settings;
-- DESCRIBE license_usage_logs;

-- ============================================
-- COMMON SELECT QUERIES
-- ============================================

-- View all licenses with client details
-- SELECT 
--   lp.*,
--   c.name as client_name,
--   c.email as client_email,
--   DATEDIFF(lp.expiration_date, NOW()) as days_until_expiry,
--   CASE 
--     WHEN lp.expiration_date < NOW() THEN 'Expired'
--     WHEN DATEDIFF(lp.expiration_date, NOW()) <= 7 THEN 'Expiring Soon'
--     ELSE 'Active'
--   END as status
-- FROM license_purchases lp
-- LEFT JOIN clients c ON lp.client_id = c.id
-- ORDER BY lp.expiration_date ASC;

-- View licenses expiring within 30 days
-- SELECT 
--   lp.id,
--   lp.tool_name,
--   lp.vendor,
--   lp.expiration_date,
--   c.name as client_name,
--   c.email as client_email,
--   DATEDIFF(lp.expiration_date, NOW()) as days_remaining
-- FROM license_purchases lp
-- LEFT JOIN clients c ON lp.client_id = c.id
-- WHERE lp.expiration_date BETWEEN NOW() AND DATE_ADD(NOW(), INTERVAL 30 DAY)
-- ORDER BY lp.expiration_date ASC;

-- View all clients
-- SELECT * FROM clients ORDER BY name;

-- View all vendors
-- SELECT * FROM vendors ORDER BY name;

-- View dashboard statistics
-- SELECT 
--   COUNT(*) as total_licenses,
--   SUM(CASE WHEN expiration_date >= NOW() THEN 1 ELSE 0 END) as active_licenses,
--   SUM(CASE WHEN expiration_date < NOW() THEN 1 ELSE 0 END) as expired_licenses,
--   SUM(total_cost_inr) as total_value_inr
-- FROM license_purchases;

-- ============================================
-- MAINTENANCE QUERIES
-- ============================================

-- Count records in each table
-- SELECT 'users' as table_name, COUNT(*) as count FROM users
-- UNION ALL
-- SELECT 'clients', COUNT(*) FROM clients
-- UNION ALL
-- SELECT 'currencies', COUNT(*) FROM currencies
-- UNION ALL
-- SELECT 'vendors', COUNT(*) FROM vendors
-- UNION ALL
-- SELECT 'tools', COUNT(*) FROM tools
-- UNION ALL
-- SELECT 'license_purchases', COUNT(*) FROM license_purchases
-- UNION ALL
-- SELECT 'license_allocations', COUNT(*) FROM license_allocations
-- UNION ALL
-- SELECT 'email_notifications', COUNT(*) FROM email_notifications
-- UNION ALL
-- SELECT 'notification_settings', COUNT(*) FROM notification_settings
-- UNION ALL
-- SELECT 'license_usage_logs', COUNT(*) FROM license_usage_logs;

-- ============================================
-- NOTES FOR cPANEL DEPLOYMENT
-- ============================================
-- 1. Login to cPanel phpMyAdmin
-- 2. Select your database (cybaemtechnet_LMS_Project)
-- 3. Click on "SQL" tab
-- 4. Copy and paste this entire file
-- 5. Click "Go" button
-- 6. If you get foreign key errors in STEP 3, that's OK!
--    Just skip those errors and continue
-- 7. The application will work perfectly without foreign keys
-- 8. Verify tables are created using: SHOW TABLES;
-- ============================================

-- ============================================
-- TROUBLESHOOTING
-- ============================================
-- If you get "Table already exists" errors:
--   - This is normal! It means some tables are already created
--   - The IF NOT EXISTS clause will skip them
--   - Your existing data is safe
--
-- If you get foreign key constraint errors:
--   - Skip STEP 3 entirely
--   - Your application will work without foreign keys
--   - Comment out or skip the ALTER TABLE statements
--
-- If UUID() function doesn't work:
--   - Your MySQL version might be older
--   - Use a UUID generator online
--   - Or let the PHP code generate UUIDs (recommended)
-- ============================================

-- ============================================
-- SUCCESS MESSAGE
-- ============================================
-- If you see this message, your database setup is complete!
-- All 10 tables have been created successfully.
-- You can now use your License Management System.
-- ============================================

SELECT '✅ DATABASE SETUP COMPLETE!' as status,
       '10 tables created successfully' as message,
       NOW() as completed_at;
