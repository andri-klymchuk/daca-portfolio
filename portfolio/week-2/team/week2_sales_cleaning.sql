CREATE TABLE sales_test AS SELECT * FROM sales;
-- Guarantee a unique row identifier for deduplication (adds `id` ONLY if it's missing).
-- NB: `CREATE TABLE ... AS SELECT` does not always carry over `id` — this line makes Step 3 reliable.
ALTER TABLE sales_test ADD COLUMN IF NOT EXISTS id SERIAL;
-- Check the row count
SELECT COUNT(*) AS row_count FROM sales_test;

-- invoices with duplicates
SELECT invoice_id, COUNT(*) AS copy_count
FROM sales
GROUP BY invoice_id
HAVING COUNT(*) > 1
ORDER BY copy_count DESC;

-- number of invoices with duplicates
SELECT COUNT(*) AS duplicate_invoice_count
FROM (
    SELECT invoice_id
    FROM sales_test
    GROUP BY invoice_id
    HAVING COUNT(*) > 1
) AS duplicates;

-- the number of duplicate rows
SELECT COUNT(*) - COUNT(DISTINCT invoice_id) AS duplicates
FROM sales;

-- NULL values in critical fields
SELECT
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS null_customer_id,
    SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END) AS null_sale_date,
    SUM(CASE WHEN total_price IS NULL THEN 1 ELSE 0 END) AS null_total_price
FROM sales_test;

-- impossible dates
SELECT COUNT(*) AS impossible_dates
FROM sales_test
WHERE sale_date > CURRENT_DATE
   OR sale_date < DATE '2020-01-01';


-- cleaning
DELETE FROM sales_test 
WHERE id NOT IN 
    ( 
      SELECT MIN(id) 
      FROM sales_test 
      GROUP BY invoice_id 
    );

SELECT COUNT(*) AS after_count FROM sales_test;
