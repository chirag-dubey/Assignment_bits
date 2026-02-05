#!/bin/bash

# Check for exactly one argument
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide exactly one directory path."
    exit 1
fi

DIR="$1"

# Check if directory exists
if [ ! -d "$DIR" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

BACKUP_DIR="$DIR/backup"

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIR"

echo "Script PID: $$"
echo "Starting background move operations..."

# Move each file in background
for file in "$DIR"/*
do
    if [ -f "$file" ]; then
        mv "$file" "$BACKUP_DIR/" &
        echo "Moved $(basename "$file") in background with PID $!"
    fi
done

# Wait for all background processes
wait

echo "All background move operations completed."
