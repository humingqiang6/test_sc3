#!/bin/bash

# Script to list running services (similar to PowerShell Get-Service) and save to a file with random name
# For Linux, we'll use systemctl to list running services

# Generate a random filename
RANDOM_FILE=$(mktemp --suffix=.txt)

# List running services using systemctl
echo "Listing running services:" > "$RANDOM_FILE"
systemctl list-units --type=service --state=running --no-pager >> "$RANDOM_FILE"

echo "Running services saved to: $RANDOM_FILE"