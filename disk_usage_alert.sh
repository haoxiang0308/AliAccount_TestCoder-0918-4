#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80
USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

if [ $USAGE -gt $THRESHOLD ]; then
  echo "ALERT: Disk usage is at ${USAGE}%!" >&2
  exit 1
else
  echo "Disk usage is at ${USAGE}%, which is OK."
  exit 0
fi