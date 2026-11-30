SELECT b.branch_name,
       COUNT(o.order_id) AS тапсырыс_саны,
       COALESCE(SUM(p.amount), 0) AS жалпы_түсім,
       COALESCE(ROUND(AVG(p.amount), 2), 0) AS орташа_чек
FROM branches b
LEFT JOIN orders o ON o.branch_id = b.branch_id AND o.order_status = 'Closed'
LEFT JOIN payments p ON p.order_id = o.order_id AND p.status = 'Paid'
GROUP BY b.branch_id, b.branch_name
ORDER BY жалпы_түсім DESC;

SELECT EXTRACT(HOUR FROM ordered_at)::INT AS сағат,
       COUNT(*) AS тапсырыс_саны,
       SUM(total_amount) AS сомасы
FROM orders
GROUP BY EXTRACT(HOUR FROM ordered_at)
ORDER BY тапсырыс_саны DESC, сағат;

SELECT cat.category_name,
       COUNT(m.item_id) AS тағам_саны,
       ROUND(AVG(m.price), 2) AS орташа_баға
FROM categories cat
JOIN menu_items m ON m.category_id = cat.category_id
GROUP BY cat.category_id, cat.category_name
HAVING AVG(m.price) >= 4000
ORDER BY орташа_баға DESC;