select 
  category,
  min(price) as min_price,
  avg(rating) as avg_rating
from products
where in_stock = 1
group by category
having avg(rating) >= 3.0
