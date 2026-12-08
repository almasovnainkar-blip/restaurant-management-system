select item_name, price, prep_time_min
from menu_items
where is_available = true
  and price >= 10000
order by price desc;

select reservation_id, customer_id, branch_id, reserved_for, guests_count, status
from reservations
where status = 'Booked'
  and guests_count >= 4
order by reserved_for;

select order_id, branch_id, ordered_at, kitchen_status, order_status, total_amount
from orders
where order_status = 'Open'
   or kitchen_status = 'Preparing';

select customer_id, full_name, vip_level
from customers
where vip_level in ('VIP', 'Gold')
order by full_name;
