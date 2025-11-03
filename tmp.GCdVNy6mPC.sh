#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <source_directory> [destination_directory]"
    echo "Example: $0 /path/to/source /path/to/backup/location"
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}"  # Default to ./backups if not specified

# Validate source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp in YYYY-MM-DD_HH-MM-SS format
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create destination backup folder with timestamp
BACKUP_DIR="$DEST_DIR/backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"

# Create the backup directory
mkdir -p "$BACKUP_DIR"

echo "Starting backup from '$SOURCE_DIR' to '$BACKUP_DIR'..."
cp -r "$SOURCE_DIR"/* "$BACKUP_DIR/"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_DIR"
else
    echo "Backup failed!"
    exit 1
fi
