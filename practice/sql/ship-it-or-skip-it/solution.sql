select 
  to_char(deploy_at, 'YYYY-MM-DD') as deploy_date,
  count(distinct log_id) as deploy_count
from deploy_logs
group by to_char(deploy_at, 'YYYY-MM-DD')
order by deploy_date
