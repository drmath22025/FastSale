-- Sample Data for FastSale Online
-- Run this after setting up the main database schema

-- Insert admin user (password: admin)
INSERT INTO users (username, email, password_hash, full_name, is_admin, is_active) VALUES
('admin', 'admin@fastsale.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj6hsxq5S/kS', 'المدير العام', true, true);

-- Insert categories
INSERT INTO categories (name, description) VALUES
('إلكترونيات', 'أجهزة إلكترونية ومعدات تقنية'),
('ملابس', 'ملابس رجالية ونسائية وأطفال'),
('مواد غذائية', 'مواد غذائية ومشروبات'),
('مستلزمات منزلية', 'أدوات ومستلزمات المنزل'),
('كتب وقرطاسية', 'كتب ومواد قرطاسية');

-- Insert sample products
INSERT INTO products (name, description, sku, category_id, purchase_price, selling_price, stock_quantity, min_stock_level) VALUES
('لابتوب Dell Inspiron', 'لابتوب Dell Inspiron 15 - معالج Intel Core i5', 'DELL-INS-001', 
 (SELECT id FROM categories WHERE name = 'إلكترونيات'), 2500.00, 3200.00, 5, 2),

('ماوس لاسلكي Logitech', 'ماوس لاسلكي عالي الدقة', 'LOG-MOU-001', 
 (SELECT id FROM categories WHERE name = 'إلكترونيات'), 45.00, 75.00, 15, 5),

('قميص قطني رجالي', 'قميص قطني أزرق مقاس L', 'SHIRT-M-L-001', 
 (SELECT id FROM categories WHERE name = 'ملابس'), 35.00, 65.00, 25, 10),

('أرز بسمتي 5 كيلو', 'أرز بسمتي درجة أولى', 'RICE-BAS-5KG', 
 (SELECT id FROM categories WHERE name = 'مواد غذائية'), 18.00, 28.00, 50, 20),

('مقلاة تيفال', 'مقلاة تيفال مقاس 28 سم', 'TEF-PAN-28', 
 (SELECT id FROM categories WHERE name = 'مستلزمات منزلية'), 85.00, 125.00, 12, 5),

('دفتر ملاحظات A4', 'دفتر ملاحظات 200 صفحة', 'NOTE-A4-200', 
 (SELECT id FROM categories WHERE name = 'كتب وقرطاسية'), 8.00, 15.00, 100, 30);

-- Insert sample customers
INSERT INTO customers (name, email, phone, address, city, customer_type, credit_limit) VALUES
('أحمد محمد السالم', 'ahmed@example.com', '0501234567', 'حي النخيل، شارع الملك فهد', 'الرياض', 'عادي', 5000.00),
('فاطمة علي الأحمد', 'fatima@example.com', '0509876543', 'حي الروضة، طريق الملك عبدالعزيز', 'جدة', 'مميز', 10000.00),
('محمد سالم القحطاني', 'mohammed@example.com', '0555555555', 'حي الفيصلية، شارع العليا', 'الرياض', 'جملة', 15000.00),
('نورا خالد المطيري', 'nora@example.com', '0544444444', 'حي الزهراء، طريق الأمير محمد', 'الدمام', 'عادي', 3000.00);

-- Insert sample suppliers
INSERT INTO suppliers (name, contact_person, email, phone, address, city) VALUES
('شركة التقنية المتقدمة', 'سالم أحمد', 'info@techadvanced.com', '0112345678', 'المنطقة الصناعية الثانية', 'الرياض'),
('مؤسسة الملابس العصرية', 'فهد محمد', 'orders@modernclothes.com', '0126789012', 'حي التجارة', 'جدة'),
('شركة المواد الغذائية الطازجة', 'عبدالله سعد', 'sales@freshfood.com', '0133456789', 'السوق المركزي', 'الدمام');

-- Insert sample sales invoices
INSERT INTO sales_invoices (invoice_number, customer_id, invoice_date, subtotal, tax_amount, total_amount, paid_amount, remaining_amount, status, payment_method, created_by) VALUES
('INV-000001', 
 (SELECT id FROM customers WHERE name = 'أحمد محمد السالم'), 
 CURRENT_DATE - INTERVAL '2 days', 
 1086.96, 163.04, 1250.00, 1250.00, 0.00, 'مدفوعة', 'نقدي',
 (SELECT id FROM users WHERE username = 'admin')),

('INV-000002', 
 (SELECT id FROM customers WHERE name = 'فاطمة علي الأحمد'), 
 CURRENT_DATE - INTERVAL '1 day', 
 773.91, 116.09, 890.00, 0.00, 890.00, 'معلقة', 'آجل',
 (SELECT id FROM users WHERE username = 'admin')),

('INV-000003', 
 (SELECT id FROM customers WHERE name = 'محمد سالم القحطاني'), 
 CURRENT_DATE, 
 1826.09, 273.91, 2100.00, 2100.00, 0.00, 'مدفوعة', 'تحويل',
 (SELECT id FROM users WHERE username = 'admin'));

-- Insert sales invoice items for first invoice
INSERT INTO sales_invoice_items (invoice_id, product_id, quantity, unit_price, tax_percentage, tax_amount, total_amount) VALUES
((SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000001'),
 (SELECT id FROM products WHERE sku = 'LOG-MOU-001'), 
 2, 75.00, 15, 22.50, 172.50),

((SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000001'),
 (SELECT id FROM products WHERE sku = 'SHIRT-M-L-001'), 
 3, 65.00, 15, 29.25, 224.25),

((SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000001'),
 (SELECT id FROM products WHERE sku = 'RICE-BAS-5KG'), 
 5, 28.00, 15, 21.00, 161.00),

((SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000001'),
 (SELECT id FROM products WHERE sku = 'NOTE-A4-200'), 
 10, 15.00, 15, 22.50, 172.50);

-- Insert sales invoice items for second invoice
INSERT INTO sales_invoice_items (invoice_id, product_id, quantity, unit_price, tax_percentage, tax_amount, total_amount) VALUES
((SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000002'),
 (SELECT id FROM products WHERE sku = 'TEF-PAN-28'), 
 2, 125.00, 15, 37.50, 287.50),

((SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000002'),
 (SELECT id FROM products WHERE sku = 'SHIRT-M-L-001'), 
 4, 65.00, 15, 39.00, 299.00),

((SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000002'),
 (SELECT id FROM products WHERE sku = 'NOTE-A4-200'), 
 20, 15.00, 15, 45.00, 345.00);

-- Insert sales invoice items for third invoice
INSERT INTO sales_invoice_items (invoice_id, product_id, quantity, unit_price, tax_percentage, tax_amount, total_amount) VALUES
((SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000003'),
 (SELECT id FROM products WHERE sku = 'DELL-INS-001'), 
 1, 3200.00, 15, 480.00, 3680.00);

-- Insert sample payments
INSERT INTO payments (payment_number, payment_type, entity_type, entity_id, invoice_id, amount, payment_method, payment_date, created_by) VALUES
('PAY-000001', 'وارد', 'عميل', 
 (SELECT id FROM customers WHERE name = 'أحمد محمد السالم'),
 (SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000001'),
 1250.00, 'نقدي', CURRENT_DATE - INTERVAL '2 days',
 (SELECT id FROM users WHERE username = 'admin')),

('PAY-000002', 'وارد', 'عميل', 
 (SELECT id FROM customers WHERE name = 'محمد سالم القحطاني'),
 (SELECT id FROM sales_invoices WHERE invoice_number = 'INV-000003'),
 2100.00, 'تحويل', CURRENT_DATE,
 (SELECT id FROM users WHERE username = 'admin'));

-- Update customer balances
UPDATE customers SET current_balance = 890.00 WHERE name = 'فاطمة علي الأحمد';

-- Insert some additional system settings
INSERT INTO system_settings (setting_key, setting_value, setting_type, description) VALUES
('backup_frequency', '24', 'number', 'تكرار النسخ الاحتياطي بالساعات'),
('max_invoice_items', '50', 'number', 'الحد الأقصى لعناصر الفاتورة'),
('auto_invoice_numbering', 'true', 'boolean', 'ترقيم الفواتير تلقائياً')
ON CONFLICT (setting_key) DO NOTHING;