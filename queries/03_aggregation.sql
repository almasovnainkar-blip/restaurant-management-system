select b.branch_name,
       count(o.order_id) as тапсырыс_саны,
       coalesce(sum(p.amount), 0) as жалпы_түсім,
       coalesce(round(avg(p.amount), 2), 0) as орташа_чек
from branches b
left join orders o on o.branch_id = b.branch_id and o.order_status = 'Closed'
left join payments p on p.order_id = o.order_id and p.status = 'Paid'
group by b.branch_id, b.branch_name
order by жалпы_түсім desc;

select extract(hour from ordered_at)::int as сағат,
       count(*) as тапсырыс_саны,
       sum(total_amount) as сомасы
from orders
group by extract(hour from ordered_at)
order by тапсырыс_саны desc, сағат;

select cat.category_name,
       count(m.item_id) as тағам_саны,
       round(avg(m.price), 2) as орташа_баға
from categories cat
join menu_items m on m.category_id = cat.category_id
group by cat.category_id, cat.category_name
having avg(m.price) >= 4000
order by орташа_баға desc;
