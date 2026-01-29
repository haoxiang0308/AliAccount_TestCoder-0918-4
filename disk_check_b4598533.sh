#!/bin/bash

# Disk usage checker script
# Alerts if disk usage exceeds 80%

THRESHOLD=80

# Get disk usage for root filesystem
USAGE=$(df / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${USAGE}% - exceeds ${THRESHOLD}% threshold!"
    # You can add notification commands here, e.g.:
    # mail -s "Disk Usage Alert" admin@example.com <<< "Disk usage is at ${USAGE}%"
else
    echo "OK: Disk usage is at ${USAGE}% (below ${THRESHOLD}% threshold)"
fi
