def running_total(deposits):
  sum = 0
  result = []
  
  for i in deposits:
    if len(deposits) > 0:
      sum = sum + i
      result.append(sum)
    else:
      result = [] 

  return result
