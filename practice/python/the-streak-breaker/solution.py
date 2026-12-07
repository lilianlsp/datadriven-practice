def remove_consecutive_dupes(items):
  if not items:
    return []
  
  result = [items[0]]
  
  for item in items[1:]:
    if item != result[-1]:
      result.append(item)
 
  return result
