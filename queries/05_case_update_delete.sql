SELECT order_id,
       total_amount,
       CASE
           WHEN total_amount >= 50000 THEN 'VIP Чек'
           WHEN total_amount >= 25000 THEN 'Орташа-Жоғары Чек'
           ELSE 'Стандарт Чек'
       END AS чек_сегменті
FROM orders;

-- Орташа чекті реттеу (акциялық бағаны жаңарту)
UPDATE order_items
SET unit_price = 4200.00
WHERE order_id = 1 AND item_id = 6;

-- Тапсырыс жалпы сомасын қайта есептеу
UPDATE orders o
SET total_amount = sub.calc_total
FROM (
    SELECT order_id, SUM(quantity * unit_price) AS calc_total
    FROM order_items
    GROUP BY order_id
) sub
WHERE o.order_id = sub.order_id;

-- Ингредиентті есептен шығару мысалы (транзакция арқылы)
BEGIN;

UPDATE inventory
SET quantity_on_hand = quantity_on_hand - 0.700,
    updated_at = CURRENT_TIMESTAMP
WHERE branch_id = 1 AND ingredient_id = 1;

INSERT INTO stock_movements (branch_id, ingredient_id, movement_type, quantity, note)
VALUES (1, 1, 'OUT', 0.700, 'Рибай стейк тапсырысы бойынша есептен шығару');

COMMIT;

-- Бас тартылған ескі брондауларды өшіру үлгісі
DELETE FROM reservations
WHERE status = 'Cancelled'
  AND reserved_for < CURRENT_TIMESTAMP - INTERVAL '1 day';