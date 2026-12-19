-- Question: Who are the best customers with their category?
SELECT c.first_name || ' ' || c.last_name AS customer,
       p.category AS category,
       SUM(s.total_price) AS total_sales
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY customer, p.category
ORDER BY total_sales DESC, customer, category
LIMIT 20;
-- Conclusion: Anna can identify high-value customers and their preferred product categories to create personalized marketing campaigns

-- Question: Who are the customers who never bought?
SELECT c.city,
       COUNT(*) AS never_bought
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.city
ORDER by never_bought DESC;
-- Conclusion: Cities which Anna should prioritize for first-purchase campaigns.

-- Question: What unsold products are there by category?
SELECT p.product_name,
       p.category
FROM products p
LEFT JOIN sales s
ON p.product_id = s.product_id
WHERE s.sale_id IS NULL
ORDER BY category;
-- Conclusion: Anna should consider targeted promotions for the 12 unsold products, especially accessories, which account for 5 of them. 
