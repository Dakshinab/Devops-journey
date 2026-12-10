#!/bin/bash

SITE=$1
STATUS=$(curl -s -o /dev/null -L -w "%{http_code}" https://$SITE)

if [ "$STATUS" -eq 200 ]; then
  echo "OK: $SITE is up ($STATUS)"
else
  echo "FAIL: $SITE gave $STATUS"
fi
