#!/bin/bash

SITE=$1

echo "Checking $SITE"
curl -s -o /dev/null -w "  status: %{http_code}\n" https://$SITE
