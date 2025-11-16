-- ============================================
-- LicenseHub Enterprise - MySQL Queries
-- Database Management Commands & Queries
-- ============================================

-- ============================================
-- DATABASE SCHEMA
-- ============================================

-- Create Users Table
CREATE TABLE IF NOT EXISTS `users` (
  `id` VARCHAR(36) PRIMARY KEY,
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `role` VARCHAR(50) DEFAULT 'user',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create Clients Table
CREATE TABLE IF NOT EXISTS `clients` (
  `id` VARCHAR(36) PRIMARY KEY,
  `serial_no` INT AUTO_INCREMENT UNIQUE,
  `user_id` VARCHAR(36),
  `name` VARCHAR(255) NOT NULL,
  `contact_person` VARCHAR(255),
  `phone` VARCHAR(50),
  `email` VARCHAR(255),
  `address` TEXT,
  `company_name` VARCHAR(255),
  `gst_treatment` VARCHAR(100),
  `source_of_supply` VARCHAR(100),
  `gst` VARCHAR(50),
  `currency_id` INT,
  `mode_of_payment` VARCHAR(100),
  `amount` DECIMAL(15,2),
  `quantity` INT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE SET NULL
);

-- Create Currencies Table
CREATE TABLE IF NOT EXISTS `currencies` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `code` VARCHAR(10) NOT NULL UNIQUE,
  `name` VARCHAR(100) NOT NULL,
  `symbol` VARCHAR(10) NOT NULL,
  `exchange_rate_to_inr` DECIMAL(10,4) DEFAULT 1.0000,
  `is_default` TINYINT(1) DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create Vendors Table
CREATE TABLE IF NOT EXISTS `vendors` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(255) NOT NULL,
  `contact_person` VARCHAR(255),
  `email` VARCHAR(255),
  `phone` VARCHAR(50),
  `address` TEXT,
  `company_name` VARCHAR(255),
  `gst_treatment` VARCHAR(100),
  `source_of_supply` VARCHAR(100),
  `gst` VARCHAR(50),
  `currency_id` INT,
  `mode_of_payment` VARCHAR(100),
  `amount` DECIMAL(15,2),
  `quantity` INT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`currency_id`) REFERENCES `currencies`(`id`) ON DELETE SET NULL
);

-- Create License Purchases Table
CREATE TABLE IF NOT EXISTS `license_purchases` (
  `id` VARCHAR(36) PRIMARY KEY,
  `client_id` VARCHAR(36),
  `user_id` VARCHAR(36),
  `tool_name` VARCHAR(255),
  `make` VARCHAR(255),
  `model` VARCHAR(255),
  `version` VARCHAR(100),
  `vendor` VARCHAR(255),
  `purchase_date` DATE,
  `expiration_date` DATE,
  `quantity` INT DEFAULT 1,
  `cost_per_user` DECIMAL(15,2),
  `total_cost` DECIMAL(15,2),
  `total_cost_inr` DECIMAL(15,2),
  `invoice_no` VARCHAR(100),
  `serial_no` VARCHAR(100),
  `currency_code` VARCHAR(10) DEFAULT 'INR',
  `original_amount` DECIMAL(15,2),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`client_id`) REFERENCES `clients`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE SET NULL
);

-- Create Notification Settings Table
CREATE TABLE IF NOT EXISTS `notification_settings` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` VARCHAR(36) NOT NULL,
  `notify_45_days` TINYINT(1) DEFAULT 0,
  `notify_30_days` TINYINT(1) DEFAULT 1,
  `notify_15_days` TINYINT(1) DEFAULT 1,
  `notify_7_days` TINYINT(1) DEFAULT 1,
  `notify_5_days` TINYINT(1) DEFAULT 0,
  `notify_1_day` TINYINT(1) DEFAULT 1,
  `notify_0_days` TINYINT(1) DEFAULT 1,
  `email_notifications_enabled` TINYINT(1) DEFAULT 1,
  `notification_time` TIME DEFAULT '09:00:00',
  `timezone` VARCHAR(50) DEFAULT 'UTC',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_user_notification` (`user_id`)
);

-- Create Email Notifications Table
CREATE TABLE IF NOT EXISTS `email_notifications` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `license_id` VARCHAR(36) NOT NULL,
  `notification_type` VARCHAR(50) NOT NULL,
  `email_status` VARCHAR(50) DEFAULT 'pending',
  `email_subject` VARCHAR(255),
  `email_body` TEXT,
  `email_sent_at` TIMESTAMP NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`license_id`) REFERENCES `license_purchases`(`id`) ON DELETE CASCADE
);

-- Create User Roles Table
CREATE TABLE IF NOT EXISTS `user_roles` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` VARCHAR(36) NOT NULL,
  `role_type` VARCHAR(50) NOT NULL,
  `can_create` TINYINT(1) DEFAULT 0,
  `can_read` TINYINT(1) DEFAULT 1,
  `can_update` TINYINT(1) DEFAULT 0,
  `can_delete` TINYINT(1) DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_user_role` (`user_id`, `role_type`)
);

-- ============================================
-- INSERT DEFAULT DATA
-- ============================================

-- Insert Default Currencies
INSERT INTO `currencies` (`code`, `name`, `symbol`, `exchange_rate_to_inr`, `is_default`) VALUES
('INR', 'Indian Rupee', '₹', 1.0000, 1),
('USD', 'US Dollar', '$', 83.0000, 0),
('AED', 'UAE Dirham', 'د.إ', 22.6500, 0)
ON DUPLICATE KEY UPDATE `code` = `code`;

-- Insert Default Admin User (password: admin123)
INSERT INTO `users` (`id`, `email`, `password`, `role`) VALUES
(UUID(), 'admin@licensehub.com', '$2b$10$rZ8qXKZ9K7XYZ3Z9K7XYZeZ9K7XYZ3Z9K7XYZ3Z9K7XYZ3Z9K7XYZ', 'admin')
ON DUPLICATE KEY UPDATE `email` = `email`;

-- ============================================
-- COMMON SELECT QUERIES
-- ============================================

-- View All Licenses
SELECT 
  lp.*,
  c.name as client_name,
  c.email as client_email,
  c.company_name,
  DATEDIFF(lp.expiration_date, CURDATE()) as days_until_expiry,
  CASE 
    WHEN lp.expiration_date < CURDATE() THEN 'Expired'
    WHEN DATEDIFF(lp.expiration_date, CURDATE()) <= 7 THEN 'Expiring Soon'
    ELSE 'Active'
  END as status
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
ORDER BY lp.expiration_date ASC;

-- View Licenses Expiring Soon (within 30 days)
SELECT 
  lp.id,
  lp.tool_name,
  lp.vendor,
  lp.expiration_date,
  c.name as client_name,
  c.email as client_email,
  DATEDIFF(lp.expiration_date, CURDATE()) as days_remaining
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY lp.expiration_date ASC;

-- View Expired Licenses
SELECT 
  lp.*,
  c.name as client_name,
  c.email as client_email
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date < CURDATE()
ORDER BY lp.expiration_date DESC;

-- View All Clients with License Count
SELECT 
  c.*,
  COUNT(lp.id) as total_licenses,
  SUM(CASE WHEN lp.expiration_date >= CURDATE() THEN 1 ELSE 0 END) as active_licenses,
  SUM(CASE WHEN lp.expiration_date < CURDATE() THEN 1 ELSE 0 END) as expired_licenses,
  SUM(lp.total_cost_inr) as total_cost_inr
FROM clients c
LEFT JOIN license_purchases lp ON c.id = lp.client_id
GROUP BY c.id
ORDER BY c.name;

-- View All Vendors
SELECT 
  v.*,
  cur.symbol as currency_symbol,
  cur.name as currency_name
FROM vendors v
LEFT JOIN currencies cur ON v.currency_id = cur.id
ORDER BY v.name;

-- View Notification Settings
SELECT * FROM notification_settings;

-- View Email Notification History
SELECT 
  en.*,
  lp.tool_name,
  lp.vendor,
  c.name as client_name
FROM email_notifications en
LEFT JOIN license_purchases lp ON en.license_id = lp.id
LEFT JOIN clients c ON lp.client_id = c.id
ORDER BY en.email_sent_at DESC
LIMIT 50;

-- ============================================
-- DASHBOARD STATISTICS QUERIES
-- ============================================

-- Overall Statistics
SELECT 
  COUNT(*) as total_licenses,
  SUM(CASE WHEN expiration_date >= CURDATE() THEN 1 ELSE 0 END) as active_licenses,
  SUM(CASE WHEN expiration_date < CURDATE() THEN 1 ELSE 0 END) as expired_licenses,
  SUM(CASE WHEN DATEDIFF(expiration_date, CURDATE()) BETWEEN 0 AND 30 THEN 1 ELSE 0 END) as expiring_soon,
  SUM(total_cost_inr) as total_cost_inr,
  SUM(CASE WHEN expiration_date >= CURDATE() THEN total_cost_inr ELSE 0 END) as active_licenses_cost
FROM license_purchases;

-- Monthly Spending Analysis
SELECT 
  DATE_FORMAT(purchase_date, '%Y-%m') as month,
  COUNT(*) as licenses_purchased,
  SUM(total_cost_inr) as total_spent_inr,
  AVG(total_cost_inr) as avg_cost_per_license
FROM license_purchases
WHERE purchase_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY DATE_FORMAT(purchase_date, '%Y-%m')
ORDER BY month DESC;

-- Top Vendors by Spending
SELECT 
  vendor,
  COUNT(*) as license_count,
  SUM(total_cost_inr) as total_spent_inr,
  AVG(total_cost_inr) as avg_cost
FROM license_purchases
GROUP BY vendor
ORDER BY total_spent_inr DESC
LIMIT 10;

-- Top Clients by Spending
SELECT 
  c.name,
  c.company_name,
  COUNT(lp.id) as license_count,
  SUM(lp.total_cost_inr) as total_spent_inr
FROM clients c
LEFT JOIN license_purchases lp ON c.id = lp.client_id
GROUP BY c.id
ORDER BY total_spent_inr DESC
LIMIT 10;

-- ============================================
-- USEFUL UPDATE QUERIES
-- ============================================

-- Update License Expiration Date
UPDATE license_purchases 
SET expiration_date = '2026-12-31' 
WHERE id = 'LICENSE_ID_HERE';

-- Extend License by 1 Year
UPDATE license_purchases 
SET expiration_date = DATE_ADD(expiration_date, INTERVAL 1 YEAR)
WHERE id = 'LICENSE_ID_HERE';

-- Update Client Information
UPDATE clients 
SET 
  name = 'New Client Name',
  email = 'newemail@example.com',
  phone = '1234567890'
WHERE id = 'CLIENT_ID_HERE';

-- Enable Email Notifications
UPDATE notification_settings 
SET email_notifications_enabled = 1
WHERE user_id = 'USER_ID_HERE';

-- Update Notification Days
UPDATE notification_settings 
SET 
  notify_30_days = 1,
  notify_15_days = 1,
  notify_7_days = 1,
  notify_1_day = 1
WHERE user_id = 'USER_ID_HERE';

-- ============================================
-- MAINTENANCE QUERIES
-- ============================================

-- Delete Old Email Notifications (older than 6 months)
DELETE FROM email_notifications 
WHERE email_sent_at < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- Find Duplicate Licenses
SELECT 
  tool_name, 
  client_id, 
  purchase_date,
  COUNT(*) as duplicate_count
FROM license_purchases
GROUP BY tool_name, client_id, purchase_date
HAVING COUNT(*) > 1;

-- Check Database Size
SELECT 
  table_name AS 'Table',
  ROUND(((data_length + index_length) / 1024 / 1024), 2) AS 'Size (MB)'
FROM information_schema.TABLES
WHERE table_schema = DATABASE()
ORDER BY (data_length + index_length) DESC;

-- ============================================
-- BACKUP & RESTORE COMMANDS
-- ============================================

-- Export Database (Run from command line)
-- mysqldump -u USERNAME -p DATABASE_NAME > backup_$(date +%Y%m%d).sql

-- Import Database (Run from command line)
-- mysql -u USERNAME -p DATABASE_NAME < backup_file.sql

-- Export Specific Table
-- mysqldump -u USERNAME -p DATABASE_NAME table_name > table_backup.sql

-- ============================================
-- SECURITY & USER MANAGEMENT
-- ============================================

-- Create New User
INSERT INTO users (id, email, password, role) 
VALUES (UUID(), 'user@example.com', 'HASHED_PASSWORD_HERE', 'user');

-- Change User Password (use bcrypt hash)
UPDATE users 
SET password = 'NEW_HASHED_PASSWORD_HERE' 
WHERE email = 'user@example.com';

-- Delete User
DELETE FROM users WHERE email = 'user@example.com';

-- ============================================
-- PERFORMANCE OPTIMIZATION
-- ============================================

-- Add Indexes for Better Performance
CREATE INDEX idx_expiration_date ON license_purchases(expiration_date);
CREATE INDEX idx_client_id ON license_purchases(client_id);
CREATE INDEX idx_vendor ON license_purchases(vendor);
CREATE INDEX idx_email_sent_at ON email_notifications(email_sent_at);

-- Analyze Table Performance
ANALYZE TABLE license_purchases;
ANALYZE TABLE clients;

-- Optimize Tables
OPTIMIZE TABLE license_purchases;
OPTIMIZE TABLE clients;

-- ============================================
-- REPORTS & ANALYTICS
-- ============================================

-- License Expiration Report (Next 90 Days)
SELECT 
  CASE 
    WHEN DATEDIFF(expiration_date, CURDATE()) <= 7 THEN '0-7 Days'
    WHEN DATEDIFF(expiration_date, CURDATE()) <= 30 THEN '8-30 Days'
    WHEN DATEDIFF(expiration_date, CURDATE()) <= 90 THEN '31-90 Days'
  END as expiry_range,
  COUNT(*) as license_count,
  SUM(total_cost_inr) as total_value_inr
FROM license_purchases
WHERE expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 90 DAY)
GROUP BY expiry_range
ORDER BY FIELD(expiry_range, '0-7 Days', '8-30 Days', '31-90 Days');

-- Currency-wise Spending
SELECT 
  currency_code,
  COUNT(*) as license_count,
  SUM(original_amount) as total_original_amount,
  SUM(total_cost_inr) as total_inr_amount
FROM license_purchases
GROUP BY currency_code
ORDER BY total_inr_amount DESC;

-- Year-wise License Purchases
SELECT 
  YEAR(purchase_date) as year,
  COUNT(*) as licenses_purchased,
  SUM(total_cost_inr) as total_spent_inr
FROM license_purchases
GROUP BY YEAR(purchase_date)
ORDER BY year DESC;

-- ============================================
-- NOTES
-- ============================================
-- 1. Always backup database before running UPDATE or DELETE queries
-- 2. Use bcrypt to hash passwords before storing in the database
-- 3. Replace 'LICENSE_ID_HERE', 'CLIENT_ID_HERE', 'USER_ID_HERE' with actual IDs
-- 4. Test queries on development database first
-- 5. Keep this file updated with new queries as needed
