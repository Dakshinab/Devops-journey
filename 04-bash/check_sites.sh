#!/bin/bash

for SITE in google.com github.com example.com
do
  echo "Checking $SITE"
  curl -s -o /dev/null -w "  status: %{http_code}\n" https://$SITE
done
