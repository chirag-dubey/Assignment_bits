
#!/bin/bash

# Check for exactly one argument
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide exactly one argument."
    exit 1
fi

# Check if path exists
if [ ! -e "$1" ]; then
    echo "Error: The specified path does not exist."
    exit 1
fi

# If argument is a file
if [ -f "$1" ]; then
    echo "The argument is a file."
    echo "Lines: $(wc -l < "$1")"
    echo "Words: $(wc -w < "$1")"
    echo "Characters: $(wc -c < "$1")"
    exit 0

# If argument is a directory
elif [ -d "$1" ]; then
    echo "The argument is a directory."
    echo "Total files: $(find "$1" -type f | wc -l)"
    echo "Text (.txt) files: $(find "$1" -type f -name "*.txt" | wc -l)"
    exit 0

else
    echo "Error: Unsupported file type."
    exit 1
fi
