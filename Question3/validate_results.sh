#!/bin/bash

FILE="marks.txt"
PASS_MARK=33

# Check if file exists and is readable
if [ ! -f "$FILE" ] || [ ! -r "$FILE" ]; then
    echo "Error: marks.txt file does not exist or is not readable."
    exit 1
fi

one_fail_count=0
all_pass_count=0

echo "Students who failed in exactly ONE subject:"
echo "------------------------------------------"

while IFS=',' read -r roll name m1 m2 m3
do
    fail_count=0

    [ "$m1" -lt "$PASS_MARK" ] && fail_count=$((fail_count + 1))
    [ "$m2" -lt "$PASS_MARK" ] && fail_count=$((fail_count + 1))
    [ "$m3" -lt "$PASS_MARK" ] && fail_count=$((fail_count + 1))

    if [ "$fail_count" -eq 1 ]; then
        echo "$roll, $name"
        one_fail_count=$((one_fail_count + 1))
    fi

    if [ "$fail_count" -eq 0 ]; then
        all_pass_count=$((all_pass_count + 1))
    fi

done < "$FILE"

echo
echo "Students who passed in ALL subjects:"
echo "-----------------------------------"

while IFS=',' read -r roll name m1 m2 m3
do
    if [ "$m1" -ge "$PASS_MARK" ] && [ "$m2" -ge "$PASS_MARK" ] && [ "$m3" -ge "$PASS_MARK" ]; then
        echo "$roll, $name"
    fi
done < "$FILE"

echo
echo "Summary:"
echo "--------"
echo "Students failed in exactly one subject: $one_fail_count"
echo "Students passed in all subjects: $all_pass_count"
