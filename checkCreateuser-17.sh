#!/bin/bash

# Write a script to check whether user exists. If it doesn't, then create a new user.
read -p "Enter the username: " username

if [[ -z "$username" ]]; then
    echo "Please enter a valid username"
    exit 1
fi

echo "Checking if user exists..."

if id "$username" &>/dev/null; then
    echo "Username already exists."
else
    if sudo useradd -m "$username"; then
        echo "User $username created successfully."
    else
        echo "Failed to create user."
        exit 1
    fi
fi