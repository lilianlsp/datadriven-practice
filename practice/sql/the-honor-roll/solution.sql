select
  lower(trim(' ·' from author)) as author,
  count(distinct commit_id) as commit_count,
  count(distinct repo_name) as repo_count
from repo_commits
where message is not null
group by lower(trim(' ·' from author))
having count(distinct commit_id) >= 24
order by author asc
