with ranked as (select  
   flag_name,
   owner,
   enabled,
   updated,
   row_number() over(partition by flag_name order by updated desc) as rn
from feat_flags)
select
  flag_name,
  owner,
  enabled,
  updated as last_change
from ranked
where rn = 1
order by last_change desc
