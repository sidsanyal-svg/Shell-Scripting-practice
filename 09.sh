#!/bin/bash
echo "Provide the option : "
echo "1. For current date"
echo "2. For list"
echo "3. For current directory"

read choice

case $choice in
     1)date;;
     2)ls -lrt;;
     3)pwd;;
     *)echo "Invalid option";;
esac