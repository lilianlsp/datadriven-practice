select 
  endpoint,
  count(distinct user_id) as user_count
from api_calls
group by endpoint
having count(distinct user_id)>60
