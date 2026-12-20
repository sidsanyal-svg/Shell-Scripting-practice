#!/bin/bash
count=1
num=5

while [ $count -le $num ]
do
   echo "Number is $count"
   let count=count+1
done