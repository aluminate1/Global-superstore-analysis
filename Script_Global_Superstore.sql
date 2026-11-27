/* ============================================================================
   ПРОЄКТ: Аналіз продажів та прибутковості Global Superstore
   ІНСТРУМЕНТ: SQLite (DBeaver)
   МЕТА: Очистка даних, виявлення точок втрати прибутку,
         підготовка агрегованих даних для подальшого аналізу в Google Sheets.
============================================================================ */

-- Чистка даних: шукаємо нульові значення --
SELECT *
FROM Global_Superstore21
WHERE "Order ID" IS NULL 
   OR Category IS NULL 
   OR Sales IS NULL;

DELETE FROM Global_Superstore21
WHERE "Order ID" IS NULL;

SELECT 
    "Order ID",
    "Order Date",
    Sales,
    Quantity,
    Profit
FROM Global_Superstore21
WHERE Sales <= 0 OR Quantity <= 0;

-- видаляємо дублікати позицій у межах одного замовлення --
DELETE FROM Global_Superstore21
WHERE "Row ID" IN (
    SELECT "Row ID"
    FROM (
        SELECT "Row ID",
               ROW_NUMBER() OVER (
                   PARTITION BY "Order ID", "Product ID" 
                   ORDER BY "Row ID"
               ) as rn
        FROM Global_Superstore21
    )
    WHERE rn > 1
);

-- шукаємо аномалії: де дата доставки менша за дату замовлення --
SELECT COUNT(*) as anomaly_shipping_count
FROM Global_Superstore21
WHERE "Ship Date" < "Order Date";

SELECT "Order ID", "Order Date", "Ship Date"
FROM Global_Superstore21
WHERE "Ship Date" < "Order Date"
LIMIT 15;

/* Дати зберігалися як текст у форматі DD-MM-YYYY, що ламало 
   хронологічне сортування та порівняння дат.
   Приводимо стовпці Order Date та Ship Date до стандарту ISO-8601 (YYYY-MM-DD). */
SELECT 
    "Order ID",
    "Order Date" AS raw_order_date,
    SUBSTR("Order Date", 7, 4) || '-' || SUBSTR("Order Date", 4, 2) || '-' || SUBSTR("Order Date", 1, 2) AS iso_order_date
FROM Global_Superstore21
LIMIT 10;

UPDATE Global_Superstore21
SET 
    "Order Date" = SUBSTR("Order Date", 7, 4) || '-' || SUBSTR("Order Date", 4, 2) || '-' || SUBSTR("Order Date", 1, 2),
    "Ship Date"  = SUBSTR("Ship Date", 7, 4) || '-' || SUBSTR("Ship Date", 4, 2) || '-' || SUBSTR("Ship Date", 1, 2)
WHERE "Order Date" LIKE '__-__-____';

-- перевіряємо знову аномалії в датах (не знаходяться)--
SELECT COUNT(*) AS anomaly_shipping_count
FROM Global_Superstore21
WHERE "Ship Date" < "Order Date";

-- Вираховуємо продажі, прибуток та маржу по категоріях -- 
SELECT 
    "Category",
    ROUND(SUM("Sales"), 2) AS total_sales,
    ROUND(SUM("Profit"), 2) AS total_profit,
    ROUND(SUM("Profit") * 100.0 / SUM("Sales"), 2) AS profit_margin_pct
FROM Global_Superstore21
GROUP BY "Category"
ORDER BY total_sales DESC;

-- шукаємо причину дуже низької маржі у furniture, перевіряємо знижки в цій категорії --
SELECT 
    "Sub-Category",
    COUNT(*) AS orders_count,
    ROUND(SUM("Sales"), 2) AS total_sales,
    ROUND(SUM("Profit"), 2) AS total_profit,
    ROUND(SUM("Profit") * 100.0 / SUM("Sales"), 2) AS profit_margin_pct,
    ROUND(AVG("Discount") * 100, 1) AS avg_discount_pct
FROM Global_Superstore21
WHERE "Category" = 'Furniture'
GROUP BY "Sub-Category"
ORDER BY total_profit ASC;

/* 
Висновок по категорії Furniture (загальна маржа 1.87%):
1. Головна причина низької маржинальності — агресивні знижки у двох підкатегоріях:
   - Tables: збиток -13,831.95 (маржа -9.84%) при середній знижці 26.4%.
   - Bookcases: збиток -3,502.87 (маржа -7.47%) при середній знижці 22.0%.
2. Прибуткові підкатегорії (Chairs та Furnishings) мають значно нижчі середні знижки (16.7% та 14.1%).
3. Рекомендація: обмежити максимальний поріг знижок на столи та книжкові шафи, щоб вивести категорію в плюс.
*/

SELECT 
    SUBSTR("Order Date", 1, 4) AS order_year,
    COUNT(DISTINCT "Order ID") AS orders_count,
    ROUND(SUM("Sales"), 2) AS total_sales,
    ROUND(SUM("Profit"), 2) AS total_profit,
    ROUND(SUM("Profit") * 100.0 / SUM("Sales"), 2) AS profit_margin_pct
FROM Global_Superstore21
GROUP BY order_year
ORDER BY order_year ASC;

/* прибуток майже подвоївся з 2011 до 2014 року, 
 в порівнянні 2011 і 2012 років продажі зменшились, але маржа виросла аж на 4,61%
 тобто бізнес заробив більше прибутку на меншому виторгу (ймовірно, через менші знижки або вигідніший асортимент)
 У 2013–2014 роках виторг і прибуток стрімко пішли вгору, але маржа трималася трохи нижче піку 2012-го */


