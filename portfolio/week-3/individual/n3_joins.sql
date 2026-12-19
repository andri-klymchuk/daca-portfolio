SELECT c.first_name || ' ' || c.last_name AS customer,
       p.category AS category,
       SUM(s.total_price) AS total_sales
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY customer, p.category
ORDER BY total_sales DESC, customer, category
LIMIT 20;

SELECT c.city,
       COUNT(*) AS never_bought
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.city
ORDER by never_bought DESC;

SELECT p.product_name,
       p.category
FROM products p
LEFT JOIN sales s
ON p.product_id = s.product_id
WHERE s.sale_id IS NULL
ORDER BY category;
