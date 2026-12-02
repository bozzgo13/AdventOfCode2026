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

min3Numbers=(0 0 0)
for ((n=0;n<3;n++)); do
  tmpKey=0
  minRecurrence=1000
  for key in "${!numbers[@]}"; do
    #echo "n=$n Compare $minRecurrence and ${numbers["$key"]}"

    el2=(${numbers["$key"]})
    #echo "$minRecurrence - $el2"
    if [[ $minRecurrence -gt $el2 ]]; then
      minRecurrence=$el2
      tmpKey=$key
    fi
    #echo "Key: $key, Value: ${numbers[$key]}"
  done
  min3Numbers[$n]=$tmpKey
  unset numbers[$tmpKey]
  echo "Found $(($n+1)). number $tmpKey with the least reccurrences (${minRecurrence} times)!"
done

echo "Result: $((${min3Numbers[0]} * ${min3Numbers[1]} * ${min3Numbers[2]}))"
