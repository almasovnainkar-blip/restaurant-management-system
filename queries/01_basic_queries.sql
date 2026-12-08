select branch_id, branch_name, city, opened_at
from branches
order by branch_id;

select item_id, item_name, price, prep_time_min, is_available
from menu_items
order by price desc;

select customer_id, full_name, vip_level, phone
from customers
order by full_name;

select table_id, branch_id, table_number, seats, zone, is_active
from tables
order by branch_id, table_number;
