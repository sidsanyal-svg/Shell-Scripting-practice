#!/bin/bash
let userid=$UID
if [ $userid -ne 0 ]; then
  echo "You are a root user"
else
  echo "You are not a root user"
fi