-- ============================================
-- FIX NOTIFICATION SETTINGS TABLE
-- Run this on cPanel to fix Settings page error
-- ============================================

-- Use your database
USE cybaemtechnet_LMS_Project;

-- ============================================
-- OPTION 1: Drop and Recreate (RECOMMENDED)
-- ============================================
-- This will delete existing notification settings data (if any)
-- But will create a perfect table structure

DROP TABLE IF EXISTS `notification_settings`;

CREATE TABLE `notification_settings` (
    `id` CHAR(36) NOT NULL,
    `user_id` CHAR(36) DEFAULT NULL,
    `notify_45_days` TINYINT(1) DEFAULT 1,
    `notify_30_days` TINYINT(1) DEFAULT 1,
    `notify_15_days` TINYINT(1) DEFAULT 1,
    `notify_7_days` TINYINT(1) DEFAULT 1,
    `notify_5_days` TINYINT(1) DEFAULT 1,
    `notify_1_day` TINYINT(1) DEFAULT 1,
    `notify_0_days` TINYINT(1) DEFAULT 1,
    `email_notifications_enabled` TINYINT(1) DEFAULT 1,
    `notification_time` TIME DEFAULT '09:00:00',
    `timezone` VARCHAR(50) DEFAULT 'UTC',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `user_id` (`user_id`),
    KEY `idx_notification_settings_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Verify table structure
DESCRIBE notification_settings;

-- ============================================
-- SUCCESS MESSAGE
-- ============================================
SELECT '✅ notification_settings table fixed!' as Status;
