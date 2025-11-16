# 🚀 cPanel Deployment Guide (Hindi)

## समस्या का समाधान: Preview/Production Build में Backend Connect नहीं हो रहा

### ✅ **Fix किया गया!**

**पहले की समस्या:**
- `npm run dev` - ✅ काम कर रहा था (frontend + backend दोनों start होते थे)
- `npm run preview` - ❌ नहीं चल रहा था (सिर्फ frontend start होता था, backend नहीं)

**अब का Solution:**
```bash
# Development के लिए (पहले जैसा ही)
npm run dev

# Production build test करने के लिए (अब backend भी start होगा)
npm run build
npm run preview
```

---

## 📦 cPanel Deployment - Complete Steps

### Step 1: Build तैयार करें

```bash
# Production build बनाएं
npm run build
```

यह `dist/` folder में built files create करेगा।

### Step 2: Files Upload करें cPanel पर

#### Option A: File Manager से
1. cPanel में login करें
2. File Manager खोलें
3. `public_html/License/` folder बनाएं (अगर नहीं है तो)
4. निम्नलिखित files/folders upload करें:

```
public_html/License/
├── dist/ folder की सभी files (index.html, assets/, etc.) को directly License/ में copy करें
├── api/ folder (पूरा folder as is)
├── .htaccess (cpanel.htaccess file को rename करके .htaccess बनाएं)
└── .env file (database credentials के साथ)
```

**Important:** `dist/` folder की files को directly `License/` folder में copy करें, न कि `dist` folder को।

#### Option B: FTP/SFTP से
```bash
# FTP client (FileZilla, etc.) से connect करें
# फिर files upload करें same structure में
```

### Step 3: .htaccess Files Setup

#### Main .htaccess (public_html/License/.htaccess)
`cpanel.htaccess` file को copy करके `.htaccess` नाम दें:

```bash
# cPanel File Manager में:
# cpanel.htaccess को select करें → Copy → .htaccess नाम दें
```

#### API .htaccess (public_html/License/api/.htaccess)
यह file पहले से ही सही तरीके से configured है। कुछ change करने की जरूरत नहीं।

### Step 4: Database Configuration

`public_html/License/api/.env` file बनाएं:

```env
# Database Settings
MYSQL_HOST=localhost
MYSQL_DATABASE=your_database_name
MYSQL_USER=your_database_user
MYSQL_PASSWORD=your_database_password

# Email Settings (Optional)
EMAIL_MODE=production
SMTP_HOST=mail.cybaemtech.net
SMTP_PORT=587
SMTP_USER=your-email@cybaemtech.net
SMTP_PASSWORD=your-email-password
SMTP_FROM=your-email@cybaemtech.net

# App Settings
APP_URL=https://cybaemtech.net/License
```

### Step 5: Database Import करें

1. cPanel → phpMyAdmin खोलें
2. अपना database select करें
3. `api/cpanel_setup.sql` file को Import करें

### Step 6: Permissions Set करें

File Manager में permissions check करें:
- Folders: 755
- Files: 644
- .env file: 644 (secure)

### Step 7: Test करें

1. Browser में जाएं: `https://cybaemtech.net/License/`
2. Login करके देखें कि सब कुछ काम कर रहा है
3. API calls check करें (Dashboard, Clients, etc.)

---

## 🔧 Troubleshooting

### Problem 1: "500 Internal Server Error"
**Solution:**
1. `.htaccess` file सही से configured है check करें
2. PHP version check करें (minimum PHP 7.4 required)
3. Error logs देखें: cPanel → Error Logs

### Problem 2: API Calls नहीं हो रहे
**Solution:**
1. Browser Console खोलें (F12)
2. Network tab में API calls check करें
3. URL verify करें: `/License/api/licenses` etc.
4. CORS headers check करें `api/.htaccess` में

### Problem 3: Database Connection Error
**Solution:**
1. `.env` file में credentials verify करें
2. Database user को proper permissions दें
3. MySQL में login करके test करें

### Problem 4: Blank Page दिख रहा है
**Solution:**
1. `index.html` file root License folder में है check करें
2. `.htaccess` में `RewriteBase /License/` सही है verify करें
3. Browser cache clear करें (Ctrl+Shift+Delete)

---

## 📝 Quick Checklist

✅ Files uploaded:
- [ ] index.html (dist/ से copy किया)
- [ ] assets/ folder (dist/ से copy किया)
- [ ] api/ folder (complete)
- [ ] .htaccess (cpanel.htaccess से rename किया)
- [ ] .env file (database credentials के साथ)

✅ Configuration:
- [ ] Database imported (cpanel_setup.sql)
- [ ] .env file में सही credentials
- [ ] .htaccess files सही जगह पर
- [ ] File permissions सही हैं

✅ Testing:
- [ ] Website load हो रहा है
- [ ] Login काम कर रहा है
- [ ] API calls successful हैं
- [ ] Dashboard data दिख रहा है

---

## 🎯 Important Notes

1. **RewriteBase**: सभी .htaccess files में `RewriteBase /License/` होना चाहिए
2. **API Path**: Frontend automatically detect करता है: `https://cybaemtech.net/License/api`
3. **PHP Version**: cPanel में PHP 7.4+ select करें
4. **File Structure**:
   ```
   public_html/License/
   ├── index.html         (dist से copy)
   ├── assets/           (dist से copy)
   ├── api/              (complete folder)
   ├── .htaccess         (cpanel.htaccess से rename)
   └── .env              (manually create with credentials)
   ```

---

## 🔐 Security Tips

1. `.env` file को web से accessible नहीं होना चाहिए (.htaccess automatically protect करता है)
2. Database credentials strong रखें
3. HTTPS enable रखें (SSL certificate)
4. Regular backups लें

---

## 📞 Need Help?

अगर कोई problem आए तो:
1. Browser Console errors check करें (F12)
2. cPanel Error Logs देखें
3. Network tab में API calls monitor करें
4. `.htaccess` और `.env` files double-check करें

---

**Happy Deploying! 🎉**
