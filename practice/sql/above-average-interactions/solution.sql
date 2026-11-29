with aggregation_cte as (select
  user_id,
  count(distinct session_id) as total_sessions,
  avg(count(distinct session_id)) over() as average_sessions
from user_sessions
group by user_id)
select 
  user_id,
  total_sessions
from aggregation_cte
where total_sessions > average_sessions
order by total_sessions desc, user_id asc
