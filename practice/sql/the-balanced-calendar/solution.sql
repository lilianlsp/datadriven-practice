select 
  content_type, 
  count(distinct content_id) as item_count
from content_items
group by 1
order by content_type ASC
