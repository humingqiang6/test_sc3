#!/bin/bash

# Check disk usage and alert if over 80%

THRESHOLD=80
USAGE=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//g')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is ${USAGE}% which is above the ${THRESHOLD}% threshold!"
    # You can add additional alert mechanisms here, such as:
    # - sending an email
    # - logging to a file
    # - sending a notification
else
    echo "Disk usage is ${USAGE}%, which is within acceptable limits."
fi