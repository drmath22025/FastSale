# إعداد قاعدة البيانات على Supabase

## الخطوات المطلوبة

### 1. إنشاء مشروع Supabase

1. انتقل إلى [supabase.com](https://supabase.com)
2. اضغط على "Start your project"
3. سجل الدخول أو أنشئ حساب جديد
4. اضغط على "New Project"
5. أدخل تفاصيل المشروع:
   - **Name**: FastSale Online
   - **Database Password**: كلمة مرور قوية (احفظها!)
   - **Region**: اختر أقرب منطقة لك
6. اضغط على "Create new project"

### 2. تشغيل SQL لإنشاء الجداول

1. انتقل إلى **SQL Editor** في لوحة تحكم Supabase
2. انسخ محتوى ملف `database_setup.sql` كاملاً
3. الصقه في SQL Editor واضغط "Run"
4. انتظر حتى يكتمل التنفيذ

### 3. إضافة البيانات التجريبية

1. في نفس SQL Editor
2. انسخ محتوى ملف `sample_data.sql` كاملاً
3. الصقه واضغط "Run"

### 4. الحصول على بيانات الاتصال

1. انتقل إلى **Settings** > **API**
2. انسخ:
   - **Project URL**: `https://your-project-id.supabase.co`
   - **anon public key**: المفتاح الطويل

### 5. تحديث متغيرات البيئة

#### للتطوير المحلي:
1. انسخ ملف `.env.example` إلى `.env`
2. حدث القيم:
```env
SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_KEY=your_supabase_anon_key_here
SECRET_KEY=your_secret_key_here
```

#### لـ GitHub Pages:
1. انتقل إلى مستودع GitHub
2. اذهب إلى **Settings** > **Secrets and variables** > **Actions**
3. أضف المتغيرات التالية:
   - `SUPABASE_URL`: رابط مشروعك
   - `SUPABASE_KEY`: المفتاح العام
   - `SECRET_KEY`: مفتاح تشفير قوي

### 6. تفعيل Row Level Security (اختياري)

لمزيد من الأمان، يمكنك تفعيل RLS:

```sql
-- تفعيل RLS للجداول الحساسة
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE sales_invoices ENABLE ROW LEVEL SECURITY;
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;

-- إنشاء سياسات الأمان
CREATE POLICY "Users can view own data" ON users
    FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can view own invoices" ON sales_invoices
    FOR SELECT USING (created_by = auth.uid());
```

## بيانات الدخول التجريبية

بعد تشغيل البيانات التجريبية:
- **اسم المستخدم**: admin
- **كلمة المرور**: admin

## الجداول المُنشأة

- `users` - المستخدمين
- `categories` - فئات المنتجات
- `products` - المنتجات
- `customers` - العملاء
- `suppliers` - الموردين
- `sales_invoices` - فواتير البيع
- `sales_invoice_items` - عناصر فواتير البيع
- `purchase_invoices` - فواتير الشراء
- `purchase_invoice_items` - عناصر فواتير الشراء
- `payments` - المدفوعات
- `inventory_movements` - حركات المخزون
- `system_settings` - إعدادات النظام
- `audit_logs` - سجل العمليات

## المميزات المُفعلة

- ✅ ترقيم تلقائي للفواتير
- ✅ تحديث المخزون تلقائياً
- ✅ تتبع حركات المخزون
- ✅ حساب الضرائب
- ✅ إدارة المدفوعات
- ✅ سجل العمليات
- ✅ الفهرسة للأداء السريع

## استكشاف الأخطاء

### خطأ "Invalid URL"
- تأكد من أن `SUPABASE_URL` صحيح ويبدأ بـ `https://`

### خطأ "Invalid API Key"
- تأكد من أن `SUPABASE_KEY` هو المفتاح العام الصحيح

### خطأ في SQL
- تأكد من تشغيل `database_setup.sql` أولاً
- تحقق من عدم وجود أخطاء في SQL Editor

## الدعم

إذا واجهت أي مشاكل:
1. تحقق من [وثائق Supabase](https://supabase.com/docs)
2. راجع [مجتمع Supabase](https://github.com/supabase/supabase/discussions)
3. تأكد من أن جميع الخطوات تمت بالترتيب الصحيح