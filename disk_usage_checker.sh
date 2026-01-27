#!/bin/bash

# Disk Usage Checker Script
# Checks disk usage and alerts if over threshold (default 80%)

THRESHOLD=80
ALERT_EMAIL="admin@example.com"  # Change this to your email for notifications

# Get disk usage for root filesystem
USAGE=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Check if usage exceeds threshold
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    MESSAGE="WARNING: Disk usage is at ${USAGE}% on $(hostname)"
    echo "$MESSAGE"
    
    # Send email alert if EMAIL variable is set
    if [ -n "$ALERT_EMAIL" ]; then
        echo "$MESSAGE" | mail -s "Disk Usage Alert" "$ALERT_EMAIL"
    fi
    
    # Log to system log
    logger "Disk usage alert: ${USAGE}% on $(hostname)"
    
    exit 1
else
    echo "Disk usage is normal at ${USAGE}%"
    exit 0
fi