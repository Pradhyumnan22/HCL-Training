-- Day 20 reporting practice. These queries assume an ecommerce schema:
-- customers, orders, order_items, products, categories, suppliers, employees.

-- 1. Customers with no orders (LEFT JOIN + IS NULL).
SELECT c.customer_id, c.customer_name
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 2. Revenue by category (pre-aggregate line revenue to avoid join multiplication).
SELECT cat.category_name, SUM(lines.revenue) AS revenue
FROM categories cat
JOIN products p ON p.category_id = cat.category_id
JOIN (SELECT product_id, SUM(quantity * unit_price) AS revenue FROM order_items GROUP BY product_id) lines
  ON lines.product_id = p.product_id
GROUP BY cat.category_id, cat.category_name ORDER BY revenue DESC;

-- 3. Categories whose average product price exceeds 1,000 (GROUP BY + HAVING).
SELECT cat.category_name, AVG(p.price) AS average_price
FROM categories cat JOIN products p ON p.category_id = cat.category_id
GROUP BY cat.category_id, cat.category_name HAVING AVG(p.price) > 1000;

-- 4. Products with more than 10 sold units.
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM products p JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name HAVING SUM(oi.quantity) > 10;

-- 5. Orders above the average order total.
SELECT order_id, customer_id, order_total FROM orders
WHERE order_total > (SELECT AVG(order_total) FROM orders);

-- 6. Employee-manager pairs (self join).
SELECT e.employee_name, m.employee_name AS manager_name
FROM employees e LEFT JOIN employees m ON m.employee_id = e.manager_id;

-- 7. Customers with at least three orders.
SELECT c.customer_name, COUNT(o.order_id) AS order_count
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name HAVING COUNT(o.order_id) >= 3;

-- 8. Full product and supplier list (UNION removes duplicate rows).
SELECT product_name AS item_name, 'PRODUCT' AS item_type FROM products
UNION
SELECT supplier_name AS item_name, 'SUPPLIER' AS item_type FROM suppliers;

-- 9. Departments with payroll above 100,000.
SELECT department_id, SUM(salary) AS payroll
FROM employees GROUP BY department_id HAVING SUM(salary) > 100000;

-- 10. Customers whose total spend is between two thresholds.
SELECT c.customer_name, SUM(o.order_total) AS total_spend
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.order_total) BETWEEN 5000 AND 20000;
