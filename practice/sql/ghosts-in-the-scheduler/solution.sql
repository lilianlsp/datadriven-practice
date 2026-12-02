select count(distinct job_id) as completed_without_end_count from batch_jobs
where lower(status) = 'completed'
and extract(year from started) = 2024
and ended is null
