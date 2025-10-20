#!/bin/bash

# Function to create a backup of a file with a random name
backup_file() {
    local source_file="$1"
    
    # Check if source file is provided
    if [[ -z "$source_file" ]]; then
        echo "Usage: backup_file <source_file>"
        return 1
    fi
    
    # Check if source file exists
    if [[ ! -f "$source_file" ]]; then
        echo "Error: Source file '$source_file' does not exist."
        return 1
    fi
    
    # Generate a random name for the backup
    local random_name=$(mktemp --suffix=.bak)
    local backup_name=$(basename "$random_name")
    
    # Create the backup
    cp "$source_file" "$backup_name"
    
    echo "Backup created: $source_file -> $backup_name"
    return 0
}

# If script is run directly (not sourced), run with first argument
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    backup_file "$1"
fi