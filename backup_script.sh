#!/bin/bash

# Script to create a backup of a file with a random name
# Usage: ./backup_script.sh <file_to_backup>

if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

file_to_backup="$1"

if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Generate a random filename for the backup
if command -v uuidgen >/dev/null 2>&1; then
    backup_name="$(uuidgen)_$(basename "$file_to_backup")"
else
    # Fallback to using date with nanoseconds if uuidgen is not available
    backup_name="$(date +%s%N)_$(basename "$file_to_backup")"
fi

# Create the backup
cp "$file_to_backup" "$backup_name"

echo "Backup created: $backup_name"