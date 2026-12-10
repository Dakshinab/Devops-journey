#!/bin/bash

LOG="$HOME/health.log"
RESULT=$(/home/dakshina/devops-journey/04-bash/health_check.sh github.com)

echo "$(date '+%Y-%m-%d %H:%M:%S') $RESULT" >> "$LOG"
