SELECT o.order_id,
       b.branch_name,
       t.table_number,
       c.full_name AS қонақ,
       e.full_name AS даяшы,
       m.item_name AS тағам,
       oi.quantity,
       (oi.quantity * oi.unit_price) AS жол_сомасы
FROM orders o
JOIN branches b ON b.branch_id = o.branch_id
LEFT JOIN tables t ON t.table_id = o.table_id
LEFT JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN employees e ON e.employee_id = o.employee_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN menu_items m ON m.item_id = oi.item_id
ORDER BY o.order_id, m.item_name;

SELECT m.item_name,
       ing.ingredient_name,
       r.quantity_needed,
       ing.unit
FROM recipes r
JOIN menu_items m ON m.item_id = r.item_id
JOIN ingredients ing ON ing.ingredient_id = r.ingredient_id
ORDER BY m.item_name;

SELECT r.reservation_id,
       c.full_name AS қонақ,
       b.branch_name,
       t.table_number,
       r.reserved_for,
       r.guests_count,
       r.status
FROM reservations r
JOIN customers c ON c.customer_id = r.customer_id
JOIN branches b ON b.branch_id = r.branch_id
JOIN tables t ON t.table_id = r.table_id
ORDER BY r.reserved_for;