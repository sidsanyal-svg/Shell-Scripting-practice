#!/bin/bash
array=(1 2 3 4 5)
echo "Value is ${array[1]}"
echo "Value is ${array[*]}"
# Get the length of the array
echo "Size is ${#array[@]}"
#To fetch the value from a specific index and upto how many occurrences
echo "Value is ${array[*]:2:2}"
#Amend the values
array+=(6 7 8)
echo "Value is ${array[@]}"