#!/bin/bash
myvar="Hey Sid, How are you doing?"
#To get the size
len=${#myvar}
echo "The length is --- $len"
#To convert to uppercase
upper=${myvar^^}
echo "The upper case is --- $upper"
#To convert to lowercase
lower=${myvar,,}
echo "The lower case is --- $lower"
#Replacement of the string
replace=${myvar/Sid/Sam}
echo "The replaced string is --- $replace"
#Slice the string
slice=${myvar:4:3}
echo "The sliced string is --- $slice"