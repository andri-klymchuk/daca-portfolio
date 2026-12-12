SELECT COUNT(DISTINCT invoice_id)
FROM sales;

SELECT COUNT(*)
FROM customers
WHERE email IS NOT NULL;

SELECT (SELECT COUNT(*) - (COUNT(DISTINCT invoice_id)) FROM sales) AS copies,
       (SELECT COUNT(*) FROM customers WHERE email IS NULL) AS no_email_customers,
       (SELECT COUNT(*) FROM sales WHERE sale_date > '2025-02-28') AS wrong_dates;

SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT invoice_id) AS invoices,
       COUNT(*) - COUNT(DISTINCT invoice_id) AS duplicates
FROM sales;

SELECT COUNT(DISTINCT invoice_id)
FROM sales;

SELECT invoice_id, COUNT(*) AS copy_count
FROM sales
GROUP BY invoice_id
HAVING COUNT(*) > 1
ORDER BY copy_count DESC
LIMIT 10;

SELECT invoice_id, id, customer_id, total_price,
       ROW_NUMBER() OVER (PARTITION BY invoice_id ORDER BY id) AS rn
FROM sales
WHERE invoice_id IN (
  SELECT invoice_id FROM sales GROUP BY invoice_id HAVING COUNT(*) > 1
)
ORDER BY invoice_id, rn
LIMIT 20;

WITH numbered AS (
  SELECT ROW_NUMBER() OVER (PARTITION BY invoice_id ORDER BY id) AS rn
  FROM sales
)
SELECT COUNT(*) AS copies
FROM numbered
WHERE rn > 1;

SELECT COUNT(*) AS total_customers,
       COUNT(*) - COUNT(email) AS email_missing,
       COUNT(*) - COUNT(phone) AS phone_missing
FROM customers;

SELECT COUNT(*)
FROM customers
WHERE email IS NOT NULL;

SELECT customer_id, first_name, email, city
FROM customers
WHERE email IS NULL
ORDER BY customer_id
LIMIT 15;

SELECT customer_id,
       first_name,
       COALESCE(email, 'missing') AS email
FROM customers
WHERE email IS NULL
ORDER BY customer_id
LIMIT 15;

SELECT COUNT(*) AS guest_purchases
FROM sales
WHERE customer_id IS NULL;

SELECT city AS original, LENGTH(city) AS city_length, COUNT(*) AS customers
FROM customers
GROUP BY city
ORDER BY LOWER(TRIM(city)), city_length;

SELECT city AS original, LENGTH(city) AS city_length, COUNT(*) AS customers
FROM customers
WHERE LOWER(TRIM(city)) = 'tallinn'
GROUP BY city
ORDER BY city_length;

SELECT INITCAP(TRIM(city)) AS clean_city,
       COUNT(*) AS customers,
       COUNT(DISTINCT city) AS spellings
FROM customers
GROUP BY INITCAP(TRIM(city))
ORDER BY customers DESC;

SELECT invoice_id,
       sale_date,
       TO_CHAR(sale_date, 'DD.MM.YYYY') AS estonian_date,
       TO_CHAR(sale_date, 'YYYY-"Q"Q') AS quarter
FROM sales
ORDER BY sale_date DESC NULLS LAST
LIMIT 10;

SELECT TO_DATE('25/01/2023', 'DD/MM/YYYY');

SELECT CAST('pole number' AS NUMERIC); --wrong query 

SELECT COUNT(*) AS bad_dates
FROM sales
WHERE sale_date > '2025-02-28';
