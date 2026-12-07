
INSERT INTO branches (branch_name, city, address, phone, opened_at) VALUES
('Qazyna Grand Almaty', 'Алматы', 'Достық даңғылы, 89', '+7 727 310 11 01', '2023-05-10'),
('Qazyna Esentai', 'Алматы', 'Әл-Фараби даңғылы, 77/8', '+7 727 310 11 02', '2024-03-15'),
('Qazyna Astana Tower', 'Астана', 'Мәңгілік Ел даңғылы, 55/11', '+7 717 250 22 01', '2023-11-01'),
('Qazyna Shymkent Plaza', 'Шымкент', 'Тәуке хан даңғылы, 42', '+7 725 240 33 01', '2025-02-20');

INSERT INTO customers (full_name, phone, email, vip_level, registered_at) VALUES
('Айгерім Сәрсенбаева', '+7 701 555 01 01', 'aigerim.s@example.kz', 'Gold', '2024-06-12'),
('Дәурен Нұрланов', '+7 702 555 01 02', 'dauren.n@example.kz', 'VIP', '2024-08-03'),
('Мадина Төлегенова', '+7 777 555 01 03', 'madina.t@example.kz', 'Standard', '2025-01-19'),
('Әлихан Омаров', '+7 705 555 01 04', 'alikhan.o@example.kz', 'Gold', '2025-04-27'),
('Самал Қасымова', '+7 708 555 01 05', 'samal.k@example.kz', 'Standard', '2025-09-10');

INSERT INTO tables (branch_id, table_number, seats, zone, is_active) VALUES
(1, 'T-01', 2, 'Main Hall', TRUE),
(1, 'T-02', 4, 'Main Hall', TRUE),
(1, 'VIP-1', 8, 'VIP Room', TRUE),
(2, 'T-01', 4, 'Terrace', TRUE),
(2, 'T-02', 6, 'Main Hall', TRUE),
(3, 'T-01', 4, 'Main Hall', TRUE),
(3, 'VIP-1', 10, 'VIP Room', TRUE),
(4, 'T-01', 4, 'Main Hall', TRUE);

INSERT INTO reservations (customer_id, branch_id, table_id, reserved_for, guests_count, status) VALUES
(1, 1, 2, '2026-11-20 19:30:00', 4, 'Completed'),
(2, 1, 3, '2026-11-21 20:00:00', 6, 'Completed'),
(3, 2, 4, '2026-11-22 13:30:00', 3, 'Completed'),
(4, 3, 7, '2026-11-23 20:30:00', 8, 'Booked'),
(5, 4, 8, '2026-11-24 18:00:00', 4, 'Cancelled');

INSERT INTO categories (category_name, description) VALUES
('Ыстық тағамдар', 'Авторлық ет және балық тағамдары'),
('Салқын тіскебасарлар', 'Премиум закускалар мен салаттар'),
('Сорпалар', 'Баяу бапталатын сорпалар'),
('Десерттер', 'Фирмалық тәттілер'),
('Сусындар', 'Коктейльдер, шай және сусындар');

INSERT INTO menu_items (category_id, item_name, price, prep_time_min, is_available) VALUES
(1, 'Рибай стейк Black Angus', 18500.00, 25, TRUE),
(1, 'Тұздалған лосось филесі', 12400.00, 18, TRUE),
(1, 'Қазы мен тары бауырсақ сеті', 14200.00, 22, TRUE),
(2, 'Буррата және қызанақ карпаччосы', 6800.00, 10, TRUE),
(3, 'Саңырауқұлақ крем-сорпасы', 4900.00, 15, TRUE),
(4, 'Шоколад фондан балмұздақпен', 4200.00, 12, TRUE),
(5, 'Цитрус лимонады', 2400.00, 5, TRUE);

INSERT INTO ingredients (ingredient_id, ingredient_name, unit, reorder_level) VALUES
(1, 'Сиыр рибай еті', 'kg', 10.000),
(2, 'Лосось филесі', 'kg', 8.000),
(3, 'Қазы', 'kg', 6.000),
(4, 'Буррата ірімшігі', 'kg', 4.000),
(5, 'Қозықұйрық саңырауқұлағы', 'kg', 5.000),
(6, 'Қара шоколад', 'kg', 3.000),
(7, 'Лимон мен апельсин', 'kg', 6.000);

SELECT setval(
    pg_get_serial_sequence('ingredients', 'ingredient_id'),
    (SELECT MAX(ingredient_id) FROM ingredients)
);

INSERT INTO recipes (item_id, ingredient_id, quantity_needed) VALUES
(1, 1, 0.350),
(2, 2, 0.280),
(3, 3, 0.300),
(4, 4, 0.180),
(5, 5, 0.200),
(6, 6, 0.120),
(7, 7, 0.150);

INSERT INTO suppliers (supplier_name, contact_phone, city) VALUES
('Steppe Meat & Agro', '+7 701 900 11 22', 'Алматы'),
('Caspian Seafood Import', '+7 702 900 33 44', 'Ақтау'),
('Saryarka Dairy & Sweets', '+7 717 900 55 66', 'Астана');

INSERT INTO inventory (branch_id, ingredient_id, quantity_on_hand) VALUES
(1, 1, 14.500), (1, 2, 2.100), (1, 3, 8.400), (1, 4, 5.200), (1, 5, 6.000), (1, 6, 4.500), (1, 7, 9.000),
(2, 1, 6.200), (2, 2, 9.500), (2, 3, 1.400), (2, 4, 3.800), (2, 5, 4.200), (2, 6, 2.100), (2, 7, 7.500),
(3, 1, 11.000), (3, 2, 6.400), (3, 3, 7.000), (3, 4, 4.500), (3, 5, 1.200), (3, 6, 5.000), (3, 7, 8.000),
(4, 1, 8.000), (4, 2, 5.000), (4, 3, 9.200), (4, 4, 2.500), (4, 5, 3.600), (4, 6, 3.200), (4, 7, 6.500);

INSERT INTO stock_movements (branch_id, ingredient_id, movement_type, quantity, moved_at, note) VALUES
(1, 1, 'IN', 20.000, '2026-11-18 09:00:00', 'Жеткізу қабылданды'),
(1, 1, 'OUT', 5.500, '2026-11-20 22:00:00', 'Кешкі тапсырыстар бойынша есептен шығару'),
(1, 2, 'OUT', 7.400, '2026-11-21 21:30:00', 'Лосось тағамдарына жұмсалды'),
(2, 3, 'OUT', 6.100, '2026-11-22 20:15:00', 'Қазы сеттері бойынша есептен шығару');

INSERT INTO employees (branch_id, full_name, role, salary, hired_at, is_active) VALUES
(1, 'Нұрсұлтан Әбілов', 'Manager', 550000.00, '2023-05-10', TRUE),
(1, 'Айдана Кенжебаева', 'Waiter', 240000.00, '2024-01-15', TRUE),
(1, 'Тимур Сәдуақасов', 'Chef', 620000.00, '2023-06-01', TRUE),
(2, 'Динара Мұхтарова', 'Manager', 520000.00, '2024-03-15', TRUE),
(2, 'Ержан Қалиев', 'Waiter', 235000.00, '2024-05-10', TRUE),
(3, 'Жансая Тұрсынова', 'Manager', 540000.00, '2023-11-01', TRUE),
(4, 'Марат Бектасов', 'Manager', 480000.00, '2025-02-20', TRUE);

INSERT INTO orders (branch_id, table_id, customer_id, employee_id, ordered_at, kitchen_status, order_status, total_amount) VALUES
(1, 2, 1, 2, '2026-11-20 19:45:00', 'Served', 'Closed', 47400.00),
(1, 3, 2, 2, '2026-11-21 20:15:00', 'Served', 'Closed', 63800.00),
(2, 4, 3, 5, '2026-11-22 13:45:00', 'Served', 'Closed', 24100.00),
(1, 1, 1, 2, '2026-11-24 20:30:00', 'Preparing', 'Open', 25300.00),
(3, 6, 4, 6, '2026-11-25 19:10:00', 'Served', 'Closed', 37000.00);

INSERT INTO order_items (order_id, item_id, quantity, unit_price) VALUES
(1, 1, 2, 18500.00),
(1, 7, 3, 2400.00),
(1, 6, 1, 4200.00),
(2, 1, 2, 18500.00),
(2, 3, 2, 14200.00),
(2, 7, 1, 2400.00),
(3, 2, 1, 12400.00),
(3, 5, 1, 4900.00),
(3, 4, 1, 6800.00),
(4, 1, 1, 18500.00),
(4, 4, 1, 6800.00),
(5, 1, 2, 18500.00);

INSERT INTO payments (order_id, payment_method, amount, paid_at, status) VALUES
(1, 'Card', 47400.00, '2026-11-20 21:10:00', 'Paid'),
(2, 'Apple Pay', 63800.00, '2026-11-21 22:05:00', 'Paid'),
(3, 'Cash', 24100.00, '2026-11-22 14:50:00', 'Paid'),
(5, 'Card', 37000.00, '2026-11-25 20:40:00', 'Paid');

INSERT INTO deliveries (supplier_id, branch_id, ingredient_id, quantity, delivery_cost, delivered_at) VALUES
(1, 1, 1, 20.000, 150000.00, '2026-11-18 09:00:00'),
(2, 1, 2, 10.000, 95000.00, '2026-11-19 10:30:00'),
(1, 2, 3, 12.000, 78000.00, '2026-11-20 11:00:00'),
(3, 3, 5, 10.000, 32000.00, '2026-11-21 08:45:00');

INSERT INTO customer_feedback (order_id, customer_id, rating, comment) VALUES
(1, 1, 5, 'Стейк мінсіз дайындалған, қызмет көрсету жоғары деңгейде.'),
(2, 2, 5, 'VIP бөлме өте ыңғайлы, қазы сеті керемет.'),
(3, 3, 4, 'Тағамдар дәмді, бірақ түскі уақытта біраз күттік.'),
(5, 4, 5, 'Астана филиалының атмосферасы ұнады.');

-- Тапсырыстар сомасын тексеру
SELECT
    o.order_id,
    o.total_amount,
    SUM(oi.quantity * oi.unit_price) AS calculated_total,
    o.total_amount = SUM(oi.quantity * oi.unit_price) AS is_correct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
ORDER BY o.order_id;
