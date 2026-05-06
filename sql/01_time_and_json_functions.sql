USE `goitrdbhw03`;

-- 1. Витягнути рік, місяць і число з атрибута date таблиці orders
SELECT
    id,
    `date`,
    YEAR(`date`) AS year,
    MONTH(`date`) AS month,
    DAY(`date`) AS day
FROM orders;

-- 2. Додати один день до атрибута date таблиці orders
SELECT
    id,
    `date`,
    DATE_ADD(`date`, INTERVAL 1 DAY) AS date_plus_one_day
FROM orders;

-- 3. Відобразити timestamp для атрибута date таблиці orders
SELECT
    id,
    `date`,
    UNIX_TIMESTAMP(`date`) AS timestamp_value
FROM orders;

-- 4. Порахувати кількість рядків у заданому часовому проміжку
SELECT
    COUNT(*) AS orders_count
FROM orders
WHERE `date` BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- 5. Створити JSON-об'єкт з id та date для кожного рядка таблиці orders
SELECT
    id,
    `date`,
    JSON_OBJECT('id', id, 'date', `date`) AS order_json
FROM orders;

