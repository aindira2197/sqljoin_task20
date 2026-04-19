SELECT 
  c.customer_id,
  c.customer_name,
  SUM(oi.order_total) AS total_spent,
  CASE 
    WHEN SUM(oi.order_total) < 1000 THEN 'Bronze'
    WHEN SUM(oi.order_total) BETWEEN 1000 AND 5000 THEN 'Silver'
    WHEN SUM(oi.order_total) BETWEEN 5001 AND 10000 THEN 'Gold'
    WHEN SUM(oi.order_total) > 10000 THEN 'Platinum'
  END AS category
FROM 
  customers c
  JOIN orders o ON c.customer_id = o.customer_id
  JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY 
  c.customer_id, c.customer_name
HAVING 
  SUM(oi.order_total) > 0
ORDER BY 
  total_spent DESC
LIMIT 100;

SELECT 
  category,
  COUNT(*) AS count,
  SUM(total_spent) AS total_spent
FROM (
  SELECT 
    c.customer_id,
    c.customer_name,
    SUM(oi.order_total) AS total_spent,
    CASE 
      WHEN SUM(oi.order_total) < 1000 THEN 'Bronze'
      WHEN SUM(oi.order_total) BETWEEN 1000 AND 5000 THEN 'Silver'
      WHEN SUM(oi.order_total) BETWEEN 5001 AND 10000 THEN 'Gold'
      WHEN SUM(oi.order_total) > 10000 THEN 'Platinum'
    END AS category
  FROM 
    customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
  GROUP BY 
    c.customer_id, c.customer_name
  HAVING 
    SUM(oi.order_total) > 0
) AS subquery
GROUP BY 
  category;

CREATE VIEW customer_categories AS
SELECT 
  c.customer_id,
  c.customer_name,
  SUM(oi.order_total) AS total_spent,
  CASE 
    WHEN SUM(oi.order_total) < 1000 THEN 'Bronze'
    WHEN SUM(oi.order_total) BETWEEN 1000 AND 5000 THEN 'Silver'
    WHEN SUM(oi.order_total) BETWEEN 5001 AND 10000 THEN 'Gold'
    WHEN SUM(oi.order_total) > 10000 THEN 'Platinum'
  END AS category
FROM 
  customers c
  JOIN orders o ON c.customer_id = o.customer_id
  JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY 
  c.customer_id, c.customer_name
HAVING 
  SUM(oi.order_total) > 0;

INSERT INTO customer_categories_archived (customer_id, customer_name, total_spent, category)
SELECT 
  customer_id,
  customer_name,
  total_spent,
  category
FROM 
  customer_categories
WHERE 
  total_spent > 10000;

CREATE TABLE customer_categories_archived (
  customer_id INT,
  customer_name VARCHAR(255),
  total_spent DECIMAL(10, 2),
  category VARCHAR(255)
);

SELECT 
  c.customer_id,
  c.customer_name,
  SUM(oi.order_total) AS total_spent,
  CASE 
    WHEN SUM(oi.order_total) < 1000 THEN 'Bronze'
    WHEN SUM(oi.order_total) BETWEEN 1000 AND 5000 THEN 'Silver'
    WHEN SUM(oi.order_total) BETWEEN 5001 AND 10000 THEN 'Gold'
    WHEN SUM(oi.order_total) > 10000 THEN 'Platinum'
  END AS category
FROM 
  customers c
  JOIN orders o ON c.customer_id = o.customer_id
  JOIN order_items oi ON o.order_id = oi.order_id
WHERE 
  c.customer_id IN (SELECT customer_id FROM customers WHERE country = 'USA')
GROUP BY 
  c.customer_id, c.customer_name
HAVING 
  SUM(oi.order_total) > 0;

SELECT 
  c.customer_id,
  c.customer_name,
  SUM(oi.order_total) AS total_spent,
  CASE 
    WHEN SUM(oi.order_total) < 1000 THEN 'Bronze'
    WHEN SUM(oi.order_total) BETWEEN 1000 AND 5000 THEN 'Silver'
    WHEN SUM(oi.order_total) BETWEEN 5001 AND 10000 THEN 'Gold'
    WHEN SUM(oi.order_total) > 10000 THEN 'Platinum'
  END AS category
FROM 
  customers c
  JOIN orders o ON c.customer_id = o.customer_id
  JOIN order_items oi ON o.order_id = oi.order_id
WHERE 
  c.customer_id IN (SELECT customer_id FROM customers WHERE country = 'Canada')
GROUP BY 
  c.customer_id, c.customer_name
HAVING 
  SUM(oi.order_total) > 0;