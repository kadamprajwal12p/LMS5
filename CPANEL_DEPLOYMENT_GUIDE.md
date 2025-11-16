# cPanel Deployment Guide - LicenseHub Enterprise

## ✅ Fixed Issues
- **Backend API routing**: Now uses RESTful routing (no .php extension needed)
- **Production build**: Frontend properly connects to backend
- **Preview mode**: Works with backend server

---

## 📦 Deployment Steps for cPanel

### Step 1: Build the Frontend
```bash
npm run build
```
Yeh `dist/` folder mein production-ready files banayega.

### Step 2: Upload Files to cPanel

#### Option A: Deploy in Root Directory
```
public_html/
├── index.html          (from dist/)
├── assets/             (from dist/assets/)
├── api/                (entire api folder)
│   ├── index.php
│   ├── .htaccess
│   ├── config/
│   ├── controllers/
│   ├── services/
│   └── ...
└── .env                (MySQL credentials)
```

#### Option B: Deploy in /License Subdirectory (Current Setup)
```
public_html/License/
├── index.html          (from dist/)
├── assets/             (from dist/assets/)
├── api/                (entire api folder)
│   ├── index.php
│   ├── .htaccess
│   ├── config/
│   ├── controllers/
│   ├── services/
│   └── ...
└── .env                (MySQL credentials)
```

### Step 3: Create/Update .env File

cPanel par `.env` file banao with MySQL credentials:

```env
# MySQL Database Configuration
MYSQL_HOST=localhost
MYSQL_USER=your_cpanel_mysql_user
MYSQL_PASSWORD=your_mysql_password
MYSQL_DATABASE=your_database_name
MYSQL_PORT=3306

# Email Configuration
EMAIL_MODE=production
APP_URL=https://cybaemtech.net
APP_ENV=production
```

**Important**: Real credentials use karo, test credentials nahi!

### Step 4: Database Setup

1. cPanel → phpMyAdmin
2. Import karo: `api/cpanel_setup.sql` (agar database empty hai)
3. Ya manually tables create karo

### Step 5: File Permissions

```bash
chmod 755 api/
chmod 644 api/*.php
chmod 644 .env
```

### Step 6: Test Deployment

1. Open: `https://cybaemtech.net/License/`
2. Check browser console (F12)
3. Login try karo
4. Dashboard dekho - data load ho raha hai?

---

## 🔧 .htaccess Configuration

### Root .htaccess (public_html/.htaccess)
```apache
<IfModule mod_rewrite.c>
  RewriteEngine On
  RewriteBase /License/
  
  # Don't rewrite if file or directory exists
  RewriteCond %{REQUEST_FILENAME} -f [OR]
  RewriteCond %{REQUEST_FILENAME} -d
  RewriteRule ^ - [L]
  
  # Don't rewrite API requests - they go to PHP backend
  RewriteCond %{REQUEST_URI} !^/License/api/
  
  # All other requests go to React app
  RewriteRule . index.html [L]
</IfModule>
```

### API .htaccess (api/.htaccess)
Already configured! ✅
- Routes all `/api/*` requests to `index.php`
- Handles RESTful endpoints

---

## 🧪 Testing Locally (Before Deployment)

### Test Production Build:
```bash
# Step 1: Build
npm run build

# Step 2: Run with backend
npm run preview:full
```

Open: `http://localhost:5001` (or 5000)

**⚠️ Important**: Hamesha `preview:full` use karo, sirf `preview` nahi!

### Test API:
```bash
# Browser console mein check karo:
# 🌐 API Configuration: should show correct baseUrl
# API calls should return 200 status
```

---

## 🐛 Troubleshooting

### Issue: "Expected JSON response but got text/plain"
**Cause**: API endpoint nahi mil raha ya error throw kar raha hai  
**Fix**: 
- Check `.htaccess` file exists in `api/` folder
- Check `.env` file has correct MySQL credentials
- Check database connection

### Issue: API calls fail with 404
**Cause**: Backend routing issue  
**Fix**:
- Ensure `api/.htaccess` file hai
- Check mod_rewrite enabled hai cPanel pe
- Verify `api/index.php` accessible hai

### Issue: Database connection error
**Cause**: MySQL credentials galat hain  
**Fix**:
- Update `.env` with correct cPanel MySQL credentials
- Check MySQL user has permissions
- Test connection: `api/test_connection.php`

### Issue: White screen on production
**Cause**: JavaScript errors ya wrong base path  
**Fix**:
- Check browser console for errors
- Verify `vite.config.ts` has correct `base: '/'` or `base: '/License/'`
- Check all files uploaded properly

---

## 📋 Checklist for Deployment

- [ ] `npm run build` successful
- [ ] Upload `dist/` contents to `public_html/License/`
- [ ] Upload `api/` folder completely
- [ ] Create/update `.env` file with real credentials
- [ ] Test database connection
- [ ] Check `.htaccess` files exist and correct
- [ ] Test login functionality
- [ ] Test API endpoints (licenses, clients, etc.)
- [ ] Test email notifications (optional)

---

## 🚀 Quick Deploy Script (Optional)

Create `deploy.sh`:
```bash
#!/bin/bash
echo "Building project..."
npm run build

echo "Build complete! Upload these to cPanel:"
echo "1. Upload dist/* to public_html/License/"
echo "2. Upload api/ folder to public_html/License/api/"
echo "3. Create .env file with MySQL credentials"
echo "4. Test at https://cybaemtech.net/License/"
```

---

**✨ Done! Aapka project production-ready hai!**
