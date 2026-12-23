select 
  err_type,
  case
      when err_tracks.count = 0 then'NONE'
      when err_tracks.count >= 1 and err_tracks.count <= 5 then 'LOW'
      when err_tracks.count >= 6 and err_tracks.count <= 20 then 'MODERATE'
      when err_tracks.count >= 21 and err_tracks.count<= 50 then 'HIGH'
      else 'CRITICAL' end severity_label
from err_tracks
where err_tracks.count is not null
