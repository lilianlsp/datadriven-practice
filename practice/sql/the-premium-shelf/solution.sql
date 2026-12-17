with product_price as (
select  
  product_id,
  total_amount/quantity as avg_unit_price
from transactions
group by product_id
)
select 
  p.product_id,
  lower(p.product_name) as product_name,
  avg_unit_price
from products p
inner join product_price t on p.product_id = t.product_id 
where avg_unit_price >= 100
group by lower(p.product_name)
order by p.product_id asc
