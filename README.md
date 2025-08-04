# FastSale Online - نظام إدارة المبيعات والمخازن

نظام شامل لإدارة المبيعات والمخازن مبني باستخدام FastAPI و JavaScript و CSS مع قاعدة بيانات Supabase.

## المميزات

### 🏪 إدارة المبيعات
- إنشاء وإدارة الفواتير
- تتبع المبيعات اليومية والشهرية
- إدارة العملاء وتاريخ المشتريات
- نظام الدفع المتعدد (نقدي، بطاقة، آجل)

### 📦 إدارة المخزون
- تتبع المنتجات والكميات
- تنبيهات المخزون المنخفض
- إدارة الفئات والتصنيفات
- تتبع حركة المخزون

### 👥 إدارة العملاء
- قاعدة بيانات شاملة للعملاء
- تتبع تاريخ المشتريات
- نظام الائتمان والحدود
- تصنيف العملاء (عادي، جملة، مميز)

### 📊 التقارير والتحليلات
- تقارير المبيعات اليومية والشهرية
- تقارير المخزون والحركة
- تحليل أداء المنتجات
- تقارير العملاء والموردين

### 🔐 الأمان
- نظام مصادقة آمن
- تشفير كلمات المرور
- إدارة الصلاحيات
- سجل العمليات (Audit Log)

## التقنيات المستخدمة

- **Backend**: FastAPI (Python)
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **Database**: Supabase (PostgreSQL)
- **UI Framework**: Bootstrap 5
- **Icons**: Bootstrap Icons
- **Charts**: Chart.js

## متطلبات التشغيل

- Python 3.8+
- حساب Supabase
- متصفح ويب حديث

## التثبيت والإعداد

### 🚀 النشر السريع

#### 🌐 GitHub Pages (موصى به للعرض التوضيحي)
1. Fork هذا المستودع
2. انتقل إلى Settings > Pages
3. اختر Source: GitHub Actions
4. سيتم نشر الموقع تلقائياً على: `https://username.github.io/FastSaleOnLine`

#### النشر على منصات أخرى
[![Deploy](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy)
[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/new/template/fastapi)
[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy)

### 💻 التثبيت المحلي

#### 1. استنساخ المشروع
```bash
git clone https://github.com/your-username/FastSaleOnLine.git
cd FastSaleOnLine
```

#### 2. إعداد قاعدة البيانات
📋 **اتبع التعليمات في ملف [SUPABASE_SETUP.md](SUPABASE_SETUP.md) لإعداد قاعدة البيانات**

#### 3. تثبيت المتطلبات
```bash
pip install -r requirements.txt
```

### 2. إعداد قاعدة البيانات

1. إنشاء مشروع جديد في [Supabase](https://supabase.com)
2. تشغيل الأوامر الموجودة في `database_setup.sql` في SQL Editor
3. نسخ URL و API Key من إعدادات المشروع

### 3. إعداد متغيرات البيئة

إنشاء ملف `.env` وإضافة المتغيرات التالية:

```env
# Supabase Configuration
SUPABASE_URL=your_supabase_url_here
SUPABASE_KEY=your_supabase_anon_key_here

# JWT Configuration
SECRET_KEY=your_secret_key_here_change_this_in_production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30

# Application Configuration
APP_NAME=FastSale Online
DEBUG=True
```

### 4. تشغيل التطبيق

```bash
python main.py
```

أو باستخدام uvicorn:

```bash
uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

### 5. الوصول للتطبيق

افتح المتصفح وانتقل إلى: `http://localhost:8000`

### 🐳 التشغيل باستخدام Docker

#### باستخدام Docker Compose
```bash
docker-compose up --build
```

#### باستخدام Docker مباشرة
```bash
# بناء الصورة
docker build -t fastsale-online .

# تشغيل الحاوية
docker run -p 8000:8000 -e SECRET_KEY=your_secret_key fastsale-online
```

## هيكل المشروع

```
FastSaleOnLine/
├── main.py                 # الملف الرئيسي للتطبيق
├── requirements.txt        # متطلبات Python
├── database_setup.sql      # إعداد قاعدة البيانات
├── .env                   # متغيرات البيئة
├── templates/             # قوالب HTML
│   ├── base.html
│   ├── index.html
│   ├── login.html
│   ├── register.html
│   └── dashboard.html
└── static/               # الملفات الثابتة
    ├── css/
    │   └── style.css
    ├── js/
    │   └── main.js
    └── images/
```

## الاستخدام

### إنشاء حساب جديد
1. انتقل إلى صفحة التسجيل
2. املأ البيانات المطلوبة
3. اضغط "إنشاء الحساب"

### تسجيل الدخول
1. انتقل إلى صفحة تسجيل الدخول
2. أدخل اسم المستخدم وكلمة المرور
3. اضغط "تسجيل الدخول"

### لوحة التحكم
بعد تسجيل الدخول، ستظهر لوحة التحكم التي تحتوي على:
- إحصائيات المبيعات اليومية
- عدد الفواتير والمنتجات
- مخطط المبيعات الأسبوعية
- الإجراءات السريعة
- آخر المعاملات
- تنبيهات المخزون

## المساهمة

نرحب بالمساهمات! يرجى اتباع الخطوات التالية:

1. Fork المشروع
2. إنشاء branch جديد (`git checkout -b feature/AmazingFeature`)
3. Commit التغييرات (`git commit -m 'Add some AmazingFeature'`)
4. Push إلى Branch (`git push origin feature/AmazingFeature`)
5. فتح Pull Request

## الترخيص

هذا المشروع مرخص تحت رخصة MIT - راجع ملف [LICENSE](LICENSE) للتفاصيل.

## الدعم

إذا واجهت أي مشاكل أو لديك أسئلة، يرجى:
- فتح Issue في GitHub
- مراسلتنا على البريد الإلكتروني
- زيارة صفحة الدعم

## خارطة الطريق

### الإصدار القادم (v1.1)
- [ ] إدارة الموردين
- [ ] فواتير الشراء
- [ ] نظام الباركود
- [ ] تصدير التقارير (PDF/Excel)
- [ ] إشعارات الهاتف المحمول

### الإصدار المستقبلي (v1.2)
- [ ] تطبيق الهاتف المحمول
- [ ] التكامل مع أنظمة الدفع
- [ ] نظام النقاط والولاء
- [ ] التحليلات المتقدمة
- [ ] API للتكامل مع أنظمة أخرى

## الشكر والتقدير

شكر خاص لجميع المساهمين والمطورين الذين ساعدوا في تطوير هذا المشروع.

---

**FastSale Online** - نظام إدارة المبيعات والمخازن الشامل 🚀