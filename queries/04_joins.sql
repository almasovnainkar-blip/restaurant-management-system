select o.order_id,
       b.branch_name,
       t.table_number,
       c.full_name as қонақ,
       e.full_name as даяшы,
       m.item_name as тағам,
       oi.quantity,
       (oi.quantity * oi.unit_price) as жол_сомасы
from orders o
join branches b on b.branch_id = o.branch_id
left join tables t on t.table_id = o.table_id
left join customers c on c.customer_id = o.customer_id
left join employees e on e.employee_id = o.employee_id
join order_items oi on oi.order_id = o.order_id
join menu_items m on m.item_id = oi.item_id
order by o.order_id, m.item_name;

select m.item_name,
       ing.ingredient_name,
       r.quantity_needed,
       ing.unit
from recipes r
join menu_items m on m.item_id = r.item_id
join ingredients ing on ing.ingredient_id = r.ingredient_id
order by m.item_name;

select r.reservation_id,
       c.full_name as қонақ,
       b.branch_name,
       t.table_number,
       r.reserved_for,
       r.guests_count,
       r.status
from reservations r
join customers c on c.customer_id = r.customer_id
join branches b on b.branch_id = r.branch_id
join tables t on t.table_id = r.table_id
order by r.reserved_for;
