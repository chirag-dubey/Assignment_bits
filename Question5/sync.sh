#!/bin/bash

DIRA="dirA"
DIRB="dirB"

# Check if both directories exist
if [ ! -d "$DIRA" ] || [ ! -d "$DIRB" ]; then
    echo "Error: dirA or dirB does not exist."
    exit 1
fi

echo "Files present only in dirA:"
echo "---------------------------"
ls "$DIRA" | grep -vxF -f <(ls "$DIRB")

echo
echo "Files present only in dirB:"
echo "---------------------------"
ls "$DIRB" | grep -vxF -f <(ls "$DIRA")

echo
echo "Files present in both directories (content comparison):"
echo "-------------------------------------------------------"

for file in "$DIRA"/*
do
    filename=$(basename "$file")

    if [ -f "$DIRB/$filename" ]; then
        if cmp -s "$DIRA/$filename" "$DIRB/$filename"; then
            echo "$filename : SAME content"
        else
            echo "$filename : DIFFERENT content"
        fi
    fi
done
