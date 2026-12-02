SELECT sale_id, total_price AS total
FROM sales
ORDER BY ASC
LIMIT 5;

SELECT COUNT(*) AS tartu_customers
FROM customers
WHERE city = 'Tartu';

SELECT COUNT(*) AS products,
       COUNT(DISTINCT category) AS categories,
       COU
NT(*) - COUNT(retail_price) AS price_missing
FROM products;

SELECT COUNT(*) AS all_rows,
       COUNT(DISTINCT invoice_id) AS invoices,
       COUNT(*) - COUNT(DISTINCT invoice_id) AS extra_copies
FROM sales;

SELECT COUNT(*) - COUNT(customer_id) AS missing_customer_ids
FROM sales;

SELECT *
FROM sales
ORDER BY total_price DESC
LIMIT 10;

SELECT COUNT(*) AS rows,
    COUNT(DISTINCT invoice_id) AS invoices
FROM sales
WHERE total_price <= 0;
