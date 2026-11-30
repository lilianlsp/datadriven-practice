select 
  content_type,
  avg(watch_seconds) as avg_watch_time
from content_items 
join content_views on content_items.content_id = content_views.content_id
group by content_type
order by content_type asc
