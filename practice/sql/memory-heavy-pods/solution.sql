select 
  distinct pod_name
from k8s_pods
where mem_used between 100 and 500
