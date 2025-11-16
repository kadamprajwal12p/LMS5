# License Management System - सेटअप गाइड

## ✅ Replit पर Migration Complete!

आपका प्रोजेक्ट Replit पर सफलतापूर्वक migrate हो गया है और काम कर रहा है!

---

## 🚨 LOCALHOST ERROR - "ECONNREFUSED ::1:8000" FIX

**अगर आपको यह error आ रहा है:**
```
Error: connect ECONNREFUSED ::1:8000
```

**तुरंत Solution:**

1. **`.env` file बनाएं** (अगर नहीं बनाई):
   ```env
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   MYSQL_DATABASE=license_db
   MYSQL_USER=root
   MYSQL_PASSWORD=your_mysql_password
   ```

2. **इन batch files में से कोई एक चलाएं:**
   - `start-preview.bat` (RECOMMENDED) ⭐
   - `start-dev.bat`
   - `start-both-servers.bat`

3. **ये दोनों servers चलने चाहिए:**
   - ✅ PHP Backend (Port 8000) - एक अलग window में
   - ✅ React Frontend (Port 5000) - दूसरी window में

**विस्तृत Solution:** [LOCALHOST_FIX_HINDI.md](LOCALHOST_FIX_HINDI.md) देखें

---

## 🏠 अपने Computer (Localhost) पर कैसे चलाएं?

### त्वरित शुरुआत (Quick Start)

#### आसान तरीका - Batch File का उपयोग करें:

1. **`.env` file बनाएं** (प्रोजेक्ट के root folder में):
   ```env
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   MYSQL_DATABASE=license_db
   MYSQL_USER=root
   MYSQL_PASSWORD=your_mysql_password
   APP_ENV=development
   ```

2. **Development mode के लिए:**
   - `start-dev.bat` file पर double-click करें
   - यह automatically दोनों servers start कर देगा

3. **Preview/Production mode के लिए:**
   - `start-preview.bat` file पर double-click करें
   - यह पहले build करेगा, फिर दोनों servers start करेगा

4. **Browser में खोलें:**
   - Dev mode: http://localhost:5000/License/
   - Preview mode: http://localhost:4173/License/

---

### Manual तरीका (अगर batch file काम न करे):

#### दो Command Prompts खोलें:

**Command Prompt 1 - Backend:**
```bash
cd C:\Users\USER\Downloads\plicense12\plicense12
php -S localhost:8000 -t api
```

**Command Prompt 2 - Frontend:**
```bash
cd C:\Users\USER\Downloads\plicense12\plicense12
npm run dev
```

---

## 🌐 cPanel पर Deploy कैसे करें?

### Step 1: Build करें
```bash
npm run build
```

### Step 2: Files Upload करें
- `dist/` folder की सभी files → `public_html/License/` में
- `api/` folder → cPanel के root में

### Step 3: Database Setup
1. cPanel में MySQL database बनाएं
2. `.env` file में credentials डालें:
   ```env
   MYSQL_HOST=localhost
   MYSQL_DATABASE=your_cpanel_db
   MYSQL_USER=your_cpanel_user
   MYSQL_PASSWORD=your_cpanel_password
   ```

### Step 4: .htaccess Configure करें
cPanel documentation में दी गई `.htaccess` files का use करें।

---

## 📋 जरूरी Files

### Development के लिए:
- ✅ `.env` - Database credentials (local के लिए)
- ✅ `start-preview.bat` - Preview mode (RECOMMENDED) ⭐
- ✅ `start-dev.bat` - Development mode
- ✅ `start-both-servers.bat` - Full stack mode (Automatic)

### Production/cPanel के लिए:
- ✅ `dist/` folder - Built frontend files
- ✅ `api/` folder - PHP backend
- ✅ `.env` - Database credentials (cPanel के लिए)
- ✅ `.htaccess` files - URL routing के लिए

---

## 🔧 Common Problems और Solutions

### Problem 1: "ECONNREFUSED ::1:8000"
**कारण:** PHP backend server नहीं चल रहा  
**Solution:** `start-dev.bat` चलाएं या manually `php -S localhost:8000 -t api` करें

### Problem 2: "Database credentials not found"
**कारण:** `.env` file नहीं है या गलत है  
**Solution:** `.env` file बनाएं और सही MySQL credentials डालें

### Problem 3: Blank white page दिख रहा है
**कारण:** Base URL configuration गलत है  
**Solution:** Browser console check करें और errors देखें

### Problem 4: API calls fail हो रहे हैं
**कारण:** Backend server नहीं चल रहा या database connection fail है  
**Solution:** 
1. PHP server running है check करें
2. `.env` file में credentials सही हैं check करें
3. MySQL service चल रही है check करें

---

## 📱 दोनों Environment में काम करता है

### ✅ Replit (Development & Testing)
- Frontend: Vite dev server (port 5000)
- Backend: PHP server (port 8000)
- Database: Environment variables से

### ✅ Localhost (Your Computer)
- Frontend: Vite dev server (port 5000)
- Backend: PHP server (port 8000)  
- Database: Local MySQL से `.env` file

### ✅ cPanel (Production)
- Frontend: Static files (built)
- Backend: PHP (cPanel के PHP handler से)
- Database: cPanel MySQL से

---

## 🆘 Help की जरूरत है?

विस्तृत guides के लिए ये files देखें:
- `LOCAL_SETUP_GUIDE.md` - Local setup के लिए step-by-step guide
- `docs/CPANEL_DEPLOYMENT_COMPLETE_GUIDE.md` - cPanel deployment guide
- `docs/EMAIL_NOTIFICATION_GUIDE.md` - Email notifications setup

---

## 🎯 Next Steps

1. ✅ Local environment test करें (`start-dev.bat` चलाकर)
2. ✅ Database properly setup करें
3. ✅ Email notifications configure करें (optional)
4. ✅ Production में deploy करें (cPanel पर)

---

**Happy Coding! 🚀**
