select 
 d.device_type,
 count(u.session_id) as session_count
from user_sessions u
join devices d on u.device_id = d.device_id
group by 1
order by session_count desc
