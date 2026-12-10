#!/bin/bash
FILE="greet.sh"

if [ -f "$FILE" ]; then
  echo "$FILE exists"
else
  echo "$FILE is missing"
fi
