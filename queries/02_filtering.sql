SELECT item_name, price, prep_time_min
FROM menu_items
WHERE is_available = TRUE
  AND price >= 10000
ORDER BY price DESC;

SELECT reservation_id, customer_id, branch_id, reserved_for, guests_count, status
FROM reservations
WHERE status = 'Booked'
  AND guests_count >= 4
ORDER BY reserved_for;

SELECT order_id, branch_id, ordered_at, kitchen_status, order_status, total_amount
FROM orders
WHERE order_status = 'Open'
   OR kitchen_status = 'Preparing';

SELECT customer_id, full_name, vip_level
FROM customers
WHERE vip_level IN ('VIP', 'Gold')
ORDER BY full_name;