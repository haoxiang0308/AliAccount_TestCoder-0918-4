#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get the disk usage percentage (removing the % sign)
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is numeric
if [[ $USAGE =~ ^[0-9]+$ ]]; then
    if [ $USAGE -gt $THRESHOLD ]; then
        echo "ALERT: Disk usage is ${USAGE}% which is above the threshold of ${THRESHOLD}%"
        # You could add additional alert mechanisms here (email, logging, etc.)
    else
        echo "Disk usage is ${USAGE}%, which is within acceptable limits."
    fi
else
    echo "Error: Could not determine disk usage"
    exit 1
fi