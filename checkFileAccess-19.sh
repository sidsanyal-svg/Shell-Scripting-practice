#!/bin/bash

#Write a script to find files with 777 permissions.
set -exo pipefail
read -p "Enter the path where file needs to be checked : " filepath
if [[ -d "$filepath" ]]; then
   cd $filepath
   ls -lrt | grep rwxrwxrwx | awk '{print $9}'
else
    echo "Please enter a valid filepath"
fi