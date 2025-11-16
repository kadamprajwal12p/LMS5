# Local Development Setup Guide (Windows)

## Problem
जब आप अपने Windows machine पर `npm run preview` या `npm run dev` चलाते हैं, तो आपको यह error मिलता है:
```
Error: connect ECONNREFUSED ::1:8000
```

**कारण:** Frontend तो चल रहा है, लेकिन PHP backend server नहीं चल रहा है।

## Solution: दोनों Servers चलाने होंगे

### Step 1: Database Configuration (.env file)

प्रोजेक्ट के root folder में `.env` file बनाएं और अपने local MySQL credentials डालें:

```env
# Database Configuration
MYSQL_HOST=localhost
MYSQL_PORT=3306
MYSQL_DATABASE=license_db
MYSQL_USER=root
MYSQL_PASSWORD=your_mysql_password

# App Configuration
APP_ENV=development

# Email Configuration (optional for now)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=your_email@gmail.com
SMTP_PASSWORD=your_app_password
SMTP_FROM_EMAIL=your_email@gmail.com
SMTP_FROM_NAME=License Management System
```

### Step 2: दो Command Prompts खोलें

#### Command Prompt 1 - PHP Backend चलाएं:
```bash
cd C:\Users\USER\Downloads\plicense12\plicense12
php -S localhost:8000 -t api
```

यह PHP server को port 8000 पर start करेगा।

#### Command Prompt 2 - Frontend चलाएं:
```bash
cd C:\Users\USER\Downloads\plicense12\plicense12
npm run dev
```

या preview के लिए:
```bash
npm run preview
```

### Step 3: Browser में खोलें

अब आपका application काम करेगा:
- Frontend: http://localhost:5000/License/ (dev mode)
- या http://localhost:4173/License/ (preview mode)
- Backend API: http://localhost:8000

---

## For cPanel Deployment

cPanel पर deploy करते समय:

1. **Build करें:**
   ```bash
   npm run build
   ```

2. **Upload files:**
   - `dist/` folder की सभी files → cPanel के `public_html/License/` में
   - `api/` folder → cPanel के root में

3. **Database setup:**
   - cPanel में MySQL database बनाएं
   - `.env` file में cPanel के database credentials डालें

4. **Configuration:**
   - `.htaccess` file properly configure करें
   - cPanel के environment variables में database credentials set करें

---

## Quick Reference

### Development (Local):
- **दोनों servers चालू करें:** PHP (port 8000) + Vite (port 5000)
- **.env file** जरूरी है database credentials के लिए

### Production (cPanel):
- **Build files upload** करें
- **Database credentials** set करें
- **Only PHP server** चलेगा (built frontend static files हैं)

---

## Common Issues

### Issue 1: "Database credentials not found"
**Solution:** `.env` file बनाएं और MySQL credentials डालें

### Issue 2: "ECONNREFUSED ::1:8000"
**Solution:** PHP backend server start करें (`php -S localhost:8000 -t api`)

### Issue 3: Port already in use
**Solution:** Different port use करें या existing process को stop करें
