with ranked as (select 
    amount,
    row_number() over(order by amount desc) as rn
from cloud_costs
group by amount
order by amount desc)
select 
  amount 
from ranked
where rn = 2
