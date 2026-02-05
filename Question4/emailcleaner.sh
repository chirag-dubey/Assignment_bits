#!/bin/bash

INPUT_FILE="emails.txt"
VALID_FILE="valid.txt"
INVALID_FILE="invalid.txt"

# Check if emails.txt exists and is readable
if [ ! -f "$INPUT_FILE" ] || [ ! -r "$INPUT_FILE" ]; then
    echo "Error: emails.txt does not exist or is not readable."
    exit 1
fi

# Regex for valid email format
VALID_REGEX='^[a-zA-Z0-9]+@[a-zA-Z]+\.com$'

# Clear output files if they exist
> "$VALID_FILE"
> "$INVALID_FILE"

# Read emails and classify
while read -r email
do
    if echo "$email" | grep -Eq "$VALID_REGEX"; then
        echo "$email" >> "$VALID_FILE"
    else
        echo "$email" >> "$INVALID_FILE"
    fi
done < "$INPUT_FILE"

# Remove duplicates from valid.txt
sort "$VALID_FILE" | uniq > temp.txt
mv temp.txt "$VALID_FILE"

echo "Email cleaning completed."
echo "Valid emails saved in valid.txt"
echo "Invalid emails saved in invalid.txt"
