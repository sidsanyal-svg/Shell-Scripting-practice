#!/bin/bash

#Write a script to convert all .txt files to bak
set -exo pipefail
read -p "Enter the folder path: " folderpath
if [[ -d "$folderpath" ]]; then
   cd "$folderpath"
   ls | grep .txt > filenamecontains.file
else
    echo "Please enter a valid folder path"
    exit 1
fi
if [[ -f "filenamecontains.file" ]]; then
   for file in $(cat filenamecontains.file); do
       mv "$file" "${file%.txt}.bak"
   done
else
   echo "No single .txt file found in the directory"
fi      