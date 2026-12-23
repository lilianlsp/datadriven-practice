select 
  count(distinct owner_id) as distinct_owners
from api_tokens
where extract(year from issued) = 2026 
and lower(status) = 'active'
