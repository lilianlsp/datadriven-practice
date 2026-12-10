with numbers_sessions as (select 
  ad_campaign,
  sum(case when clicked then 1 else 0 end) as sum_clicked,
  count(*) as impressions,
  sum(revenue) as total_revenue 
from ad_impressions
group by ad_campaign)
select
ad_campaign,
round(sum_clicked * 100.0 / impressions, 2) as ctr_pct,
total_revenue,
impressions
from numbers_sessions
where sum_clicked*100.0/impressions > 20
order by ctr_pct desc
