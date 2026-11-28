def unflatten(flat: dict) -> dict:
  result = {}
  
  for key, value in flat.items():
    parts = key.split(".")
    current = result 
    
    for part in parts[:-1]:
      current = current.setdefault(part,{})
    
    current[parts[-1]] = value

  return result
