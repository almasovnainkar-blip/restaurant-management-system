-- 1. Ең танымал тағамдар
SELECT m.item_name,
       cat.category_name,
       SUM(oi.quantity) AS сатылған_порция,
       SUM(oi.quantity * oi.unit_price) AS тағам_түсімі
FROM order_items oi
JOIN menu_items m ON m.item_id = oi.item_id
JOIN categories cat ON cat.category_id = m.category_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY m.item_id, m.item_name, cat.category_name
ORDER BY сатылған_порция DESC, тағам_түсімі DESC;

-- 2. Филиалдар бойынша табыс, орташа чек және қонақ бағасы
SELECT b.branch_name,
       b.city,
       COUNT(DISTINCT o.order_id) AS жабылған_тапсырыстар,
       COALESCE(SUM(p.amount), 0) AS жалпы_түсім,
       COALESCE(ROUND(AVG(p.amount), 2), 0) AS орташа_чек,
       COALESCE(ROUND(AVG(cf.rating), 2), 0) AS орташа_баға
FROM branches b
LEFT JOIN orders o ON o.branch_id = b.branch_id AND o.order_status = 'Closed'
LEFT JOIN payments p ON p.order_id = o.order_id AND p.status = 'Paid'
LEFT JOIN customer_feedback cf ON cf.order_id = o.order_id
GROUP BY b.branch_id, b.branch_name, b.city
ORDER BY жалпы_түсім DESC;

-- 3. Сағаттық пик жүктемесі
SELECT EXTRACT(HOUR FROM ordered_at)::INT AS сағат,
       COUNT(*) AS тапсырыс_саны,
       SUM(total_amount) AS сомасы
FROM orders
GROUP BY EXTRACT(HOUR FROM ordered_at)
ORDER BY сағат;

-- 4. Қоймада таусылған немесе аз қалған ингредиенттер
SELECT b.branch_name,
       i.ingredient_name,
       inv.quantity_on_hand AS қалдық,
       i.reorder_level AS шекті_мөлшер,
       i.unit,
       CASE
           WHEN inv.quantity_on_hand = 0 THEN 'Таусылды'
           WHEN inv.quantity_on_hand < i.reorder_level THEN 'Аз қалды (Тапсырыс беру керек)'
           ELSE 'Қалыпты'
       END AS күйі
FROM inventory inv
JOIN branches b ON b.branch_id = inv.branch_id
JOIN ingredients i ON i.ingredient_id = inv.ingredient_id
WHERE inv.quantity_on_hand <= i.reorder_level
ORDER BY inv.quantity_on_hand ASC;