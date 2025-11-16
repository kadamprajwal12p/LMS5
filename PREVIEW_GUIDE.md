# Preview Build Guide

## Problem Fixed ✅

Preview mode ab properly kaam karega! Frontend aur backend dono saath mein chalenge.

## Updated Commands

### Development Mode (Recommended for local work)
```bash
npm run dev
```
Yeh command:
- PHP backend start karega (port 8000)
- React frontend start karega (port 5000)
- Development mode mein hot reload hoga

### Preview Mode (Production build test)

#### Step 1: Build karo
```bash
npm run build
```

#### Step 2: Preview chalao (Backend ke saath)
```bash
npm run preview:full
```

**⚠️ Important**: Sirf `npm run preview` mat chalao! Woh sirf frontend chalata hai aur backend nahi.

Hamesha `npm run preview:full` use karo, jo:
- PHP backend start karega (port 8000)
- Built frontend serve karega (port 5000)
- Production build test kar sakte ho

## Quick Commands

| Command | Purpose |
|---------|---------|
| `npm run dev` | Development mode (hot reload) |
| `npm run build` | Production build banao |
| `npm run preview:full` | Production build ko backend ke saath test karo |
| `npm run dev:full` | Build + Preview full (ek command mein) |

## Troubleshooting

### Agar "ECONNREFUSED 127.0.0.1:8000" error aa raha hai:
- Matlab backend server nahi chal raha
- Solution: `npm run preview:full` use karo, sirf `npm run preview` nahi

### Agar database error aa raha hai:
- Check karo ki .env file mein MySQL credentials sahi hain
- Ensure karo ki MySQL server chal raha hai

## For Production (cPanel)

Production deployment ke liye:
1. Build files upload karo
2. cPanel mein directly API call hogi (proxy nahi)
3. Email system automatically kaam karega

---

**Made with ❤️ by Replit Agent**
