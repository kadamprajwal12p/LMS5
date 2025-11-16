# MySQL Quick Reference - LicenseHub Enterprise

## 📁 Database Files Location

All MySQL-related files are in the project root directory:

1. **`mysql-queries.sql`** (14KB) - Complete SQL queries and commands
2. **`DATABASE_GUIDE.md`** (6.3KB) - Comprehensive documentation and usage guide
3. **`MYSQL_QUICK_REFERENCE.md`** - This file (quick reference)

---

## 🚀 Most Commonly Used Queries

### 1. View All Active Licenses
```sql
SELECT 
  lp.tool_name,
  lp.vendor,
  lp.expiration_date,
  c.name as client_name,
  DATEDIFF(lp.expiration_date, CURDATE()) as days_remaining
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date >= CURDATE()
ORDER BY lp.expiration_date ASC;
```

### 2. Check Licenses Expiring in Next 30 Days
```sql
SELECT 
  lp.tool_name,
  lp.expiration_date,
  c.name as client_name,
  c.email as client_email,
  DATEDIFF(lp.expiration_date, CURDATE()) as days_remaining
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY days_remaining ASC;
```

### 3. View Expired Licenses
```sql
SELECT 
  lp.tool_name,
  lp.vendor,
  lp.expiration_date,
  c.name as client_name,
  DATEDIFF(CURDATE(), lp.expiration_date) as days_expired
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date < CURDATE()
ORDER BY lp.expiration_date DESC;
```

### 4. Dashboard Statistics
```sql
SELECT 
  COUNT(*) as total_licenses,
  SUM(CASE WHEN expiration_date >= CURDATE() THEN 1 ELSE 0 END) as active_licenses,
  SUM(CASE WHEN expiration_date < CURDATE() THEN 1 ELSE 0 END) as expired_licenses,
  SUM(total_cost_inr) as total_value_inr,
  AVG(total_cost_inr) as avg_cost_per_license
FROM license_purchases;
```

### 5. View All Clients
```sql
SELECT * FROM clients ORDER BY name;
```

### 6. Client License Summary
```sql
SELECT 
  c.name,
  c.email,
  COUNT(lp.id) as total_licenses,
  SUM(CASE WHEN lp.expiration_date >= CURDATE() THEN 1 ELSE 0 END) as active,
  SUM(CASE WHEN lp.expiration_date < CURDATE() THEN 1 ELSE 0 END) as expired,
  SUM(lp.total_cost_inr) as total_spent_inr
FROM clients c
LEFT JOIN license_purchases lp ON c.id = lp.client_id
GROUP BY c.id
ORDER BY total_spent_inr DESC;
```

### 7. Top 10 Vendors by Spending
```sql
SELECT 
  vendor,
  COUNT(*) as license_count,
  SUM(total_cost_inr) as total_spent_inr,
  AVG(total_cost_inr) as avg_cost_inr
FROM license_purchases
GROUP BY vendor
ORDER BY total_spent_inr DESC
LIMIT 10;
```

### 8. Monthly Spending Report (Last 12 Months)
```sql
SELECT 
  DATE_FORMAT(purchase_date, '%Y-%m') as month,
  DATE_FORMAT(purchase_date, '%M %Y') as month_name,
  COUNT(*) as licenses_purchased,
  SUM(total_cost_inr) as total_spent_inr,
  AVG(total_cost_inr) as avg_cost
FROM license_purchases
WHERE purchase_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY DATE_FORMAT(purchase_date, '%Y-%m')
ORDER BY month DESC;
```

### 9. Update License Expiration Date
```sql
-- Extend a specific license by 1 year
UPDATE license_purchases 
SET expiration_date = DATE_ADD(expiration_date, INTERVAL 1 YEAR)
WHERE id = 'YOUR_LICENSE_ID';

-- Set specific expiration date
UPDATE license_purchases 
SET expiration_date = '2026-12-31'
WHERE id = 'YOUR_LICENSE_ID';
```

### 10. Add New License
```sql
INSERT INTO license_purchases (
  id, client_id, tool_name, vendor, 
  purchase_date, expiration_date, 
  quantity, cost_per_user, total_cost, total_cost_inr,
  currency_code
) VALUES (
  UUID(), 
  'CLIENT_ID_HERE',
  'Microsoft Office 365',
  'Microsoft',
  '2025-10-28',
  '2026-10-28',
  10,
  5000.00,
  50000.00,
  50000.00,
  'INR'
);
```

---

## 🔧 Maintenance Queries

### Delete Old Notifications (6+ months old)
```sql
DELETE FROM email_notifications 
WHERE email_sent_at < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);
```

### Optimize Database Tables
```sql
OPTIMIZE TABLE license_purchases;
OPTIMIZE TABLE clients;
OPTIMIZE TABLE email_notifications;
```

### Check Database Size
```sql
SELECT 
  table_name AS 'Table',
  ROUND(((data_length + index_length) / 1024 / 1024), 2) AS 'Size (MB)'
FROM information_schema.TABLES
WHERE table_schema = DATABASE()
ORDER BY (data_length + index_length) DESC;
```

---

## 📊 How to Access in cPanel

1. **Login to cPanel**
2. **Open phpMyAdmin**
3. **Select your database** (cybaemtechnet_LMS_Project)
4. **Click "SQL" tab**
5. **Copy and paste** queries from above or from `mysql-queries.sql`
6. **Click "Go"** to execute

---

## 🔐 Current Database Connection

Your database is already configured with these environment variables:
- **MYSQL_HOST**: 82.25.105.94
- **MYSQL_DATABASE**: cybaemtechnet_LMS_Project
- **MYSQL_USER**: [Configured in Secrets]
- **MYSQL_PASSWORD**: [Configured in Secrets]

---

## 📚 More Information

- For complete query collection: See **`mysql-queries.sql`**
- For detailed documentation: See **`DATABASE_GUIDE.md`**
- For table schema: See **`mysql-queries.sql`** (Database Schema section)

---

## ⚡ Quick Tips

1. **Always backup** before running UPDATE or DELETE queries
2. **Test queries** on development database first
3. **Use LIMIT** when testing SELECT queries on large tables
4. **Create indexes** for frequently queried columns
5. **Regular maintenance** - Run OPTIMIZE TABLE monthly

---

**Last Updated**: October 28, 2025
