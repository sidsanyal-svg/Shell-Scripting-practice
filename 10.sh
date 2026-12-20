#!/bin/bash
read -p "Enter your age : " age
read -p "Enter your country : " country
if [[ $age -ge 18 && $country == "INDIA" ]]; then
    echo "You're eligible to vote"
else
    echo "You aren't eligible to vote"
fi