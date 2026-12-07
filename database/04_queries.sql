
-- 1. SHOW ALL BRANCHES

SELECT *
FROM branches
ORDER BY branch_id;


-- 2. SHOW ALL CUSTOMERS

SELECT *
FROM customers
ORDER BY customer_id;


-- 3. SHOW MENU ITEMS WITH CATEGORY

SELECT
    m.item_id,
    m.item_name,
    c.category_name,
    m.price,
    m.prep_time_min
FROM menu_items m
JOIN categories c ON m.category_id = c.category_id
ORDER BY m.price DESC;


-- 4. SHOW ORDERS WITH CUSTOMER AND BRANCH

SELECT
    o.order_id,
    c.full_name AS customer_name,
    b.branch_name,
    o.ordered_at,
    o.order_status,
    o.total_amount
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
JOIN branches b ON o.branch_id = b.branch_id
ORDER BY o.order_id;


-- 5. SHOW ORDER DETAILS

SELECT
    o.order_id,
    m.item_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_total
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN menu_items m ON oi.item_id = m.item_id
ORDER BY o.order_id;


-- 6. TOTAL REVENUE BY BRANCH

SELECT
    b.branch_name,
    SUM(p.amount) AS total_revenue
FROM branches b
JOIN orders o ON b.branch_id = o.branch_id
JOIN payments p ON o.order_id = p.order_id
WHERE p.status = 'Paid'
GROUP BY b.branch_name
ORDER BY total_revenue DESC;


-- 7. NUMBER OF ORDERS BY BRANCH

SELECT
    b.branch_name,
    COUNT(o.order_id) AS total_orders
FROM branches b
LEFT JOIN orders o ON b.branch_id = o.branch_id
GROUP BY b.branch_name
ORDER BY total_orders DESC;


-- 8. CUSTOMERS WITH MORE THAN ONE ORDER

SELECT
    c.full_name,
    COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) > 1;


-- 9. AVERAGE ORDER AMOUNT

SELECT
    ROUND(AVG(total_amount), 2) AS average_order_amount
FROM orders;


-- 10. MOST POPULAR MENU ITEMS

SELECT
    m.item_name,
    SUM(oi.quantity) AS total_sold
FROM menu_items m
JOIN order_items oi ON m.item_id = oi.item_id
GROUP BY m.item_id, m.item_name
ORDER BY total_sold DESC;


-- 11. EMPLOYEES WITH THEIR BRANCHES

SELECT
    e.full_name,
    e.role,
    e.salary,
    b.branch_name
FROM employees e
JOIN branches b ON e.branch_id = b.branch_id
ORDER BY e.salary DESC;


-- 12. INVENTORY WITH INGREDIENT NAMES

SELECT
    b.branch_name,
    i.ingredient_name,
    inv.quantity_on_hand,
    i.unit
FROM inventory inv
JOIN branches b ON inv.branch_id = b.branch_id
JOIN ingredients i ON inv.ingredient_id = i.ingredient_id
ORDER BY b.branch_name, i.ingredient_name;


-- 13. INGREDIENTS BELOW REORDER LEVEL

SELECT
    i.ingredient_name,
    inv.quantity_on_hand,
    i.reorder_level,
    b.branch_name
FROM inventory inv
JOIN ingredients i ON inv.ingredient_id = i.ingredient_id
JOIN branches b ON inv.branch_id = b.branch_id
WHERE inv.quantity_on_hand < i.reorder_level
ORDER BY inv.quantity_on_hand;


-- 14. ORDERS ABOVE AVERAGE AMOUNT

SELECT
    order_id,
    total_amount
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
)
ORDER BY total_amount DESC;


-- 15. CUSTOMERS WHO MADE PAYMENTS

SELECT
    full_name,
    phone
FROM customers
WHERE customer_id IN (
    SELECT DISTINCT customer_id
    FROM orders
    WHERE customer_id IS NOT NULL
);


-- 16. CUSTOMER FEEDBACK

SELECT
    c.full_name,
    o.order_id,
    f.rating,
    f.comment
FROM customer_feedback f
JOIN customers c ON f.customer_id = c.customer_id
JOIN orders o ON f.order_id = o.order_id
ORDER BY f.rating DESC;


-- 17. CREATE VIEW: CUSTOMER ORDERS

CREATE OR REPLACE VIEW customer_orders AS
SELECT
    o.order_id,
    c.full_name AS customer_name,
    b.branch_name,
    o.ordered_at,
    o.total_amount,
    o.order_status
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
JOIN branches b ON o.branch_id = b.branch_id;


-- 18. CREATE VIEW: BRANCH REVENUE

CREATE OR REPLACE VIEW branch_revenue AS
SELECT
    b.branch_id,
    b.branch_name,
    COALESCE(SUM(p.amount), 0) AS total_revenue
FROM branches b
LEFT JOIN orders o ON b.branch_id = o.branch_id
LEFT JOIN payments p
    ON o.order_id = p.order_id AND p.status = 'Paid'
GROUP BY b.branch_id, b.branch_name;


-- 19. CREATE VIEW: POPULAR DISHES

CREATE OR REPLACE VIEW popular_dishes AS
SELECT
    m.item_name,
    SUM(oi.quantity) AS total_sold
FROM menu_items m
JOIN order_items oi ON m.item_id = oi.item_id
GROUP BY m.item_id, m.item_name;


-- 20. CREATE VIEW: LOW STOCK

CREATE OR REPLACE VIEW low_stock AS
SELECT
    b.branch_name,
    i.ingredient_name,
    inv.quantity_on_hand,
    i.reorder_level
FROM inventory inv
JOIN branches b ON inv.branch_id = b.branch_id
JOIN ingredients i ON inv.ingredient_id = i.ingredient_id
WHERE inv.quantity_on_hand < i.reorder_level;


-- 21. CHECK CUSTOMER ORDERS VIEW

SELECT *
FROM customer_orders;


-- 22. CHECK BRANCH REVENUE VIEW

SELECT *
FROM branch_revenue;


-- 23. CHECK POPULAR DISHES VIEW

SELECT *
FROM popular_dishes
ORDER BY total_sold DESC;


-- 24. CHECK LOW STOCK VIEW

SELECT *
FROM low_stock;
