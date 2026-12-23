with ranked as (select 
  product_id,
  total_amount,
  row_number() over(
      partition by product_id
      order by total_amount asc) as rn

from transactions),
avg_price as (
select
  product_id,
  total_amount as base_price,
  avg(total_amount) over() as average_price
from ranked
where rn = 1)
select 
  product_id,
  base_price
from avg_price
where base_price > average_price
