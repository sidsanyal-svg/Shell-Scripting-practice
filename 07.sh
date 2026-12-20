#!/bin/bash
echo "Enter a number:"
read number
if [[ $number -gt 40 ]]; then
    echo "Passed"
else
    echo "Failed"
fi