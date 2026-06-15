# 🧠 ASD Detect – Setup Guide (على لاب جديد)

## المتطلبات الأساسية

| البرنامج | الإصدار المطلوب | رابط التحميل |
|---|---|---|
| Python | 3.10 أو 3.11 (لا تستخدم 3.13) | https://www.python.org/downloads/ |
| Node.js | 18 أو أحدث | https://nodejs.org/ |
| Git (اختياري) | أي إصدار | https://git-scm.com/ |

> ⚠️ **مهم:** عند تنزيل Python اختار **"Add Python to PATH"** من أول خطوة في التنصيب.

---

## الخطوة 1 – نقل المشروع

انقل مجلد المشروع `مشروع تخرج التوحد` على اللاب الجديد.  
افتح PowerShell أو CMD **داخل مجلد المشروع** وابدأ من الخطوة 2.

---

## الخطوة 2 – تنصيب متطلبات الـ Backend (Python)

```powershell
# انتقل لمجلد الباك-إند
cd backend

# نصّب كل الـ libraries
pip install -r requirements.txt
```

> ⏳ هيأخد وقت أول مرة (خصوصاً TensorFlow، حجمه حوالي 500 MB).  
> ✅ لو شفت أي WARNING عادي، المهم ما يظهرش ERROR.

---

## الخطوة 3 – تشغيل الـ Backend

```powershell
# من داخل مجلد backend
python app.py
```

**انتظر حتى تشوف هذه الرسائل:**
```
✅ [1/3] AQ-10 Model loaded: Logistic Regression
✅ [2/3] Image CNN model loaded
✅ [3/3] Video SVM + MobileNetV2 loaded

=======================================================
  ASD Detection API  –  Starting on http://0.0.0.0:8000
  Health check → http://localhost:8000/health
  API Docs     → http://localhost:8000/docs
=======================================================

INFO:     Uvicorn running on http://0.0.0.0:8000
```

**للتأكد إن كل الموديلز اشتغلوا:**  
افتح المتصفح وادخل: http://localhost:8000/health  
المفروض تشوف:
```json
{
  "status": "healthy",
  "models": {
    "aq10_model":  { "loaded": true },
    "image_model": { "loaded": true },
    "video_model": { "loaded": true }
  }
}
```

---

## الخطوة 4 – تنصيب وتشغيل الـ Frontend

افتح Terminal/PowerShell جديد (اتركش اللي فيه الباك-إند شغال):

```powershell
# من مجلد المشروع الأساسي
cd frontend

# نصّب الـ packages
npm install

# شغّل الـ Frontend
npm run dev
```

**انتظر حتى تشوف:**
```
  VITE  vx.x.x  ready

  ➜  Local:   http://localhost:5174/
```

---

## الخطوة 5 – افتح الموقع

افتح المتصفح وادخل: **http://localhost:5174**

---

## التشغيل السريع (بعد المرة الأولى)

بعد ما نصّبت كل حاجة، تقدر تشغّل المشروع بضغطة واحدة:

**كليك دبل على:**
```
start.bat
```

هيفتح نافذتين CMD تلقائياً: واحدة للباك-إند وواحدة للفرونت-إند.

---

## الـ Endpoints المتاحة

| الـ Endpoint | الطريقة | الوصف |
|---|---|---|
| `/` | GET | ابدأ هنا – بيأكد إن السيرفر شغال |
| `/health` | GET | حالة الـ 3 موديلز |
| `/docs` | GET | واجهة API التفاعلية (Swagger) |
| `/predict` | POST | موديل AQ-10 (الاستبيان) |
| `/predict-image` | POST | موديل CNN (صورة وجه) |
| `/predict-video` | POST | موديل Video SVM (فيديو حركة) |

---

## Ports المستخدمة

| الخدمة | الـ Port |
|---|---|
| FastAPI Backend | http://localhost:8000 |
| React Frontend | http://localhost:5174 |

---

## حل المشاكل الشائعة

### ❌ `port already in use` أو `10048`
```powershell
# اعرف مين بيستخدم الـ Port
netstat -ano | findstr :8000

# وقّف البروسيس (استبدل XXXX بالـ PID اللي ظهرلك)
taskkill /PID XXXX /F
```

### ❌ `ModuleNotFoundError`
```powershell
pip install -r backend/requirements.txt
```

### ❌ TensorFlow مش بيشتغل
- تأكد إنك بتستخدم Python 3.10 أو 3.11 (مش 3.12+ أو 3.9–)
- جرب: `pip install tensorflow==2.16.1`

### ❌ `npm install` بياخد وقت طويل
- عادي، اتحلى صبر 😄
- لو اتوقف، احذف مجلد `node_modules` وعيد `npm install`

---

## هيكل المشروع

```
مشروع تخرج التوحد/
├── backend/
│   ├── app.py              ← السيرفر الرئيسي (FastAPI)
│   └── requirements.txt    ← متطلبات Python
├── frontend/
│   ├── src/                ← كود React
│   ├── public/             ← الصور والـ assets
│   └── package.json        ← متطلبات Node.js
├── results/
│   ├── best_model.pkl                    ← موديل AQ-10
│   ├── autism_image_model_advanced.keras ← موديل CNN الصورة
│   └── video_svm_model.pkl               ← موديل الفيديو SVM
├── start.bat               ← السكريبت للتشغيل الفوري
└── SETUP_GUIDE.md          ← هذا الملف
```
