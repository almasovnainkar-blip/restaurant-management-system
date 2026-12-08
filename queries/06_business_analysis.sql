select m.item_name,
       cat.category_name,
       sum(oi.quantity) as сатылған_порция,
       sum(oi.quantity * oi.unit_price) as тағам_түсімі
from order_items oi
join menu_items m on m.item_id = oi.item_id
join categories cat on cat.category_id = m.category_id
join orders o on o.order_id = oi.order_id
where o.order_status <> 'Cancelled'
group by m.item_id, m.item_name, cat.category_name
order by сатылған_порция desc, тағам_түсімі desc;


select b.branch_name,
       b.city,
       count(distinct o.order_id) as жабылған_тапсырыстар,
       coalesce(sum(p.amount), 0) as жалпы_түсім,
       coalesce(round(avg(p.amount), 2), 0) as орташа_чек,
       coalesce(round(avg(cf.rating), 2), 0) as орташа_баға
from branches b
left join orders o on o.branch_id = b.branch_id and o.order_status = 'Closed'
left join payments p on p.order_id = o.order_id and p.status = 'Paid'
left join customer_feedback cf on cf.order_id = o.order_id
group by b.branch_id, b.branch_name, b.city
order by жалпы_түсім desc;


select extract(hour from ordered_at)::int as сағат,
       count(*) as тапсырыс_саны,
       sum(total_amount) as сомасы
from orders
group by extract(hour from ordered_at)
order by сағат;


select b.branch_name,
       i.ingredient_name,
       inv.quantity_on_hand as қалдық,
       i.reorder_level as шекті_мөлшер,
       i.unit,
       case
           when inv.quantity_on_hand = 0 then 'Таусылды'
           when inv.quantity_on_hand < i.reorder_level then 'Аз қалды (Тапсырыс беру керек)'
           else 'Қалыпты'
       end as күйі
from inventory inv
join branches b on b.branch_id = inv.branch_id
join ingredients i on i.ingredient_id = inv.ingredient_id
where inv.quantity_on_hand <= i.reorder_level
order by inv.quantity_on_hand asc;
