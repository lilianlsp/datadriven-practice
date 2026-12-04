with time_arrangement as (select 
  extract(quarter from call_time) as quarter,
  extract(year from call_time) as year,
  avg(latency) as avg_latency
from api_calls
where endpoint = '/api/v1/orders'
and extract(year from call_time) between 2023 and 2025
group by extract(quarter from call_time), extract(year from call_time)),
all_quarters as (select y.year, q.quarter
  from (values (2023), (2024), (2025)) as y(year)
  cross join (values (1), (2), (3), (4)) as q(quarter)),
quarter_table as (select 
  case 
    when a.quarter = 1 then 'Q1'
    when a.quarter = 2 then 'Q2'
    when a.quarter = 3 then 'Q3'
  else 'Q4' end as quarter_name,
  a.quarter,
  a.year,
  coalesce(t.avg_latency, 120.0) as avg_latency  
from all_quarters a
left join time_arrangement t
  on t.year = a.year and t.quarter = a.quarter)
select
  concat(year, '-', quarter_name) as quarter,
  avg_latency,
  lag(avg_latency) over(order by concat(year, '-', quarter_name)) as prev_avg_latency,
  avg_latency - (lag(avg_latency) over(order by concat(year, '-', quarter_name))) as qoq_change
from quarter_table
