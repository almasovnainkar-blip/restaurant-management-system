SELECT branch_id, branch_name, city, opened_at
FROM branches
ORDER BY branch_id;

SELECT item_id, item_name, price, prep_time_min, is_available
FROM menu_items
ORDER BY price DESC;

SELECT customer_id, full_name, vip_level, phone
FROM customers
ORDER BY full_name;

SELECT table_id, branch_id, table_number, seats, zone, is_active
FROM tables
ORDER BY branch_id, table_number;