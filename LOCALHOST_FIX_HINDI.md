# 🔧 Localhost Error Fix - ECONNREFUSED ::1:8000

## ❌ Aapko Jo Error Aa Raha Hai:

```
Error: connect ECONNREFUSED ::1:8000
```

**Browser mein dikhai de raha hai:**
- "Failed to load resource: the server responded with a status of 500"
- "Expected JSON response but got text/plain"

---

## 🔍 Problem Kya Hai?

Aap **sirf Frontend** chala rahe ho (`npm run dev:full`), lekin **PHP Backend server** nahi chal raha!

**Frontend** → ✅ Chal raha hai (Port 5001)  
**Backend** → ❌ Nahi chal raha (Port 8000 required hai)

---

## ✅ Solution - Dono Servers Ek Saath Chalayein

### **Method 1: Batch File (SABSE AASAAN)** ⭐

#### Step 1: Check .env File
Project folder mein `.env` file honi chahiye:

```env
MYSQL_HOST=localhost
MYSQL_PORT=3306
MYSQL_DATABASE=license_db
MYSQL_USER=root
MYSQL_PASSWORD=your_mysql_password
APP_ENV=development
```

#### Step 2: Batch File Chalayein

**Option A - Preview/Production Mode:**
```
start-preview.bat पर double-click करें
```
यह automatically:
- ✅ Project को build karegi
- ✅ PHP Backend start karegi (Port 8000)
- ✅ Frontend start karegi (Port 5000)

**Option B - Development Mode:**
```
start-dev.bat पर double-click करें
```
यह automatically दोनों servers start कर देगा।

**Option C - Full Stack (New):**
```
start-both-servers.bat पर double-click करें
```
यह सबसे अच्छा option है - सब कुछ automatic!

---

### **Method 2: Manual (Do Command Prompts)** 

अगर batch files काम नहीं कर रहे:

#### Command Prompt 1 - PHP Backend:
```bash
cd C:\Users\USER\Downloads\plicense13\plicense13
php -S localhost:8000 -t api
```

**Output dikhai dega:**
```
[Thu Oct 30 12:17:00 2025] PHP 8.x Development Server (http://localhost:8000) started
```

#### Command Prompt 2 - Frontend:
```bash
cd C:\Users\USER\Downloads\plicense13\plicense13
npm run dev
```

**या Preview के लिए:**
```bash
npm run build
npm run preview
```

---

## 🎯 Sahi Tarika - Step by Step

### **सबसे अच्छा तरीका यह है:**

1. **MySQL चेक करें** - MySQL service चल रही हो
2. **`.env` file बनाएं** - Database credentials डालें
3. **`start-preview.bat` चलाएं** - एक ही click में सब कुछ
4. **Browser खोलें** - http://localhost:5000/License/

---

## ✅ कैसे Check करें कि दोनों Servers चल रहे हैं?

### Backend (PHP) Check:
Browser में खोलें: http://localhost:8000

**सही output:**
```json
{"message":"API is working"}
```

या कोई भी response आए (error नहीं होना चाहिए "Unable to connect")

### Frontend Check:
Browser में खोलें: http://localhost:5000/License/

**सही output:** Login page दिखाई देगा

---

## 🐛 Common Problems और Solutions

### Problem 1: "Port 8000 already in use"
**Solution:**
```bash
# Check कौन use kar raha hai
netstat -ano | findstr :8000

# Task kill करें
taskkill /PID [process_id] /F
```

### Problem 2: "Port 5000 already in use"
**Solution:** 
Frontend automatically अगले port पर चला जाएगा (5001, 5002, etc.)
यह normal है - कोई problem नहीं!

### Problem 3: ".env file not found"
**Solution:**
Project के root folder में `.env` file बनाएं और MySQL credentials डालें

### Problem 4: "Database connection failed"
**Solution:**
1. MySQL service चल रही है check करें
2. `.env` में credentials सही हैं check करें
3. Database `license_db` बना हुआ है check करें

---

## 📝 Quick Checklist

Before running application:

- [ ] MySQL installed और running
- [ ] `.env` file बनाई और credentials डाले
- [ ] `npm install` चलाया (पहली बार)
- [ ] Port 8000 free है
- [ ] Dono batch files project folder में हैं

---

## 🚀 Final Steps

1. ✅ `.env` file check करें
2. ✅ `start-preview.bat` पर double-click करें
3. ✅ 2 windows खुलेंगी:
   - PHP Backend (black window - port 8000)
   - Frontend (current window - port 5000)
4. ✅ Browser में खोलें: http://localhost:5000/License/
5. ✅ Login करें और काम शुरू करें!

---

## 💡 Pro Tip

**सबसे आसान तरीका:**

```bash
# एक ही command से सब कुछ:
start-both-servers.bat
```

यह file automatically:
- Backend start करेगी
- Build करेगी
- Frontend start करेगी
- सब कुछ setup हो जाएगा!

---

**अब काम करेगा! 🎉**

Agar फिर भी problem हो, तो:
1. Dono Command Prompts की screenshot लें
2. Browser console errors check करें (F12 press करें)
3. Error messages share करें
