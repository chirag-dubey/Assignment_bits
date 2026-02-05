#!/bin/bash

INPUT_FILE="input.txt"

# Check if input file exists and is readable
if [ ! -f "$INPUT_FILE" ] || [ ! -r "$INPUT_FILE" ]; then
    echo "Error: input.txt does not exist or is not readable."
    exit 1
fi

# Clear output files
> vowels.txt
> consonants.txt
> mixed.txt

# Read words one by one
tr -c 'a-zA-Z' '\n' < "$INPUT_FILE" | while read -r word
do
    [ -z "$word" ] && continue

    lower_word=$(echo "$word" | tr 'A-Z' 'a-z')

    # Only vowels
    if echo "$lower_word" | grep -Eq '^[aeiou]+$'; then
        echo "$word" >> vowels.txt

    # Only consonants
    elif echo "$lower_word" | grep -Eq '^[bcdfghjklmnpqrstvwxyz]+$'; then
        echo "$word" >> consonants.txt

    # Mixed words starting with consonant
    elif echo "$lower_word" | grep -Eq '^[bcdfghjklmnpqrstvwxyz][a-z]*$' \
         && echo "$lower_word" | grep -q '[aeiou]' \
         && echo "$lower_word" | grep -q '[bcdfghjklmnpqrstvwxyz]'; then
        echo "$word" >> mixed.txt
    fi

done

echo "Pattern classification completed."
