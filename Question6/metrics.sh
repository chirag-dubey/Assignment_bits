#!/bin/bash

FILE="input.txt"

# Check if input file exists and is readable
if [ ! -f "$FILE" ] || [ ! -r "$FILE" ]; then
    echo "Error: input.txt does not exist or is not readable."
    exit 1
fi

# Convert text to one word per line, remove punctuation, convert to lowercase
WORDS=$(tr -c 'a-zA-Z' '\n' < "$FILE" | tr 'A-Z' 'a-z' | grep -v '^$')

# Longest word
LONGEST_WORD=$(echo "$WORDS" | awk '{ if (length($0) > max) { max = length($0); word = $0 } } END { print word }')

# Shortest word
SHORTEST_WORD=$(echo "$WORDS" | awk '{ if (NR == 1 || length($0) < min) { min = length($0); word = $0 } } END { print word }')

# Average word length
TOTAL_LENGTH=$(echo "$WORDS" | awk '{ sum += length($0) } END { print sum }')
TOTAL_WORDS=$(echo "$WORDS" | wc -l)
AVERAGE_LENGTH=$(awk "BEGIN { printf \"%.2f\", $TOTAL_LENGTH / $TOTAL_WORDS }")

# Unique word count
UNIQUE_WORDS=$(echo "$WORDS" | sort | uniq | wc -l)

# Display results
echo "Longest word: $LONGEST_WORD"
echo "Shortest word: $SHORTEST_WORD"
echo "Average word length: $AVERAGE_LENGTH"
echo "Total unique words: $UNIQUE_WORDS"
