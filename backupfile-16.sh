#!/bin/bash

# Write a script to create backup of a file with today's date.
set -exo pipefail
today=$(date +%Y-%m-%d)

echo "Enter the filename alongwith path : "
read filename

if [[ -f "$filename" ]]; then
    cp "$filename" "${filename}.${today}.log"
    echo "Backup created successfully"
else
    echo "File doesn't exists"
fi