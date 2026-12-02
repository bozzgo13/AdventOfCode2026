#!/bin/bash
declare -A numbers

file="input.txt"
while read -r LINE; do
  #echo "Line $LINE"
  if [[ -v numbers[$LINE] ]]; then
    #echo "Element exists!"
    ((numbers[$LINE]++))
  else
    #echo "Element doesn't exists"
    numbers[$LINE]=1
  fi
  #echo "Recurrence: ${numbers[$LINE]}"
done <$file

max3Numbers=(0 0 0)
for ((n=0;n<3;n++)); do
  tmpKey=0
  maxRecurrence=0
  for key in "${!numbers[@]}"; do
    #echo "n=$n Compare $maxRecurrence and ${numbers["$key"]}"

    el2=(${numbers["$key"]})
    #echo "$maxRecurrence - $el2"
    if [[ $el2 -gt $maxRecurrence ]]; then
      maxRecurrence=$el2
      tmpKey=$key
    fi
    #echo "Key: $key, Value: ${numbers[$key]}"
  done
  max3Numbers[$n]=$tmpKey
  unset numbers[$tmpKey]
  echo "Found $(($n+1)). number $tmpKey with the most reccurrences (${maxRecurrence} times)!"
done

echo "Result: $((${max3Numbers[0]} * ${max3Numbers[1]} * ${max3Numbers[2]}))"
