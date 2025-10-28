#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get the disk usage percentage (removing the % sign)
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than threshold
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${USAGE}% which is above the ${THRESHOLD}% threshold!"
    # Optionally, you could send an email or log this to a file
    # echo "$(date): Disk usage at ${USAGE}%" >> /var/log/disk_usage.log
else
    echo "Disk usage is at ${USAGE}%, which is within acceptable limits."
fi