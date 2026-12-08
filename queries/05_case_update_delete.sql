select order_id,
       total_amount,
       case
           when total_amount >= 50000 then 'VIP Чек'
           when total_amount >= 25000 then 'Орташа-Жоғары Чек'
           else 'Стандарт Чек'
       end as чек_сегменті
from orders;


update order_items
set unit_price = 4200.00
where order_id = 1 and item_id = 6;


update orders o
set total_amount = sub.calc_total
from (
    select order_id, sum(quantity * unit_price) as calc_total
    from order_items
    group by order_id
) sub
where o.order_id = sub.order_id;


begin;

update inventory
set quantity_on_hand = quantity_on_hand - 0.700,
    updated_at = current_timestamp
where branch_id = 1 and ingredient_id = 1;

insert into stock_movements (branch_id, ingredient_id, movement_type, quantity, note)
values (1, 1, 'OUT', 0.700, 'Рибай стейк тапсырысы бойынша есептен шығару');

commit;


delete from reservations
where status = 'Cancelled'
  and reserved_for < current_timestamp - interval '1 day';
