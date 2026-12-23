#!/bin/bash

#Write a script to create user from file
set -exo pipefail
read -p "Enter the filename alongwith path: " filepath
if [[ -f "$filepath" ]]; then
   for name in $(cat $filepath); do
       sudo useradd $name
       echo "$name user created successfully"
    done
else
    echo "Please enter a valid filename"
fi