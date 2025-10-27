#!/bin/bash

# Function to create a backup of a file with a random name
create_backup() {
    local source_file="$1"
    
    # Check if source file is provided
    if [[ -z "$source_file" ]]; then
        echo "Usage: $0 <file_to_backup>"
        exit 1
    fi
    
    # Check if source file exists
    if [[ ! -f "$source_file" ]]; then
        echo "Error: File '$source_file' does not exist."
        exit 1
    fi
    
    # Generate a random filename for the backup
    # Using timestamp and random string to ensure uniqueness
    backup_name="backup_$(basename "$source_file")_$(date +%Y%m%d_%H%M%S)_$RANDOM"
    
    # Create the backup
    cp "$source_file" "$backup_name"
    
    if [[ $? -eq 0 ]]; then
        echo "Backup created successfully: $backup_name"
    else
        echo "Error: Failed to create backup."
        exit 1
    fi
}

# Call the function with the provided argument
create_backup "$1"