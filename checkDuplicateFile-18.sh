#!/bin/bash

#Write a script to check if duplicate file present"
set -exo pipefail
read -p "Enter the folder path to check duplicate file : " filepath
if [[ ! -d "$filepath" ]]; then
    echo "Directory does not exist!"
    exit 1
fi
    find "$filepath" -type f -exec sha256sum {} + | sort | uniq -D -w 64 | cut -c 67- > duplicate.txt

if [[ -s duplicate.txt ]]; then
    echo "Duplicate files found!"
    cat duplicate.txt
else
    echo "No duplicate files found!"
fi
