
#!/bin/bash

# Check for exactly one argument
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide exactly one log file as an argument."
    exit 1
fi

LOGFILE="$1"

# Check if file exists and is readable
if [ ! -f "$LOGFILE" ] || [ ! -r "$LOGFILE" ]; then
    echo "Error: Log file does not exist or is not readable."
    exit 1
fi

# Count total log entries
TOTAL_ENTRIES=$(wc -l < "$LOGFILE")

# Count log levels
INFO_COUNT=$(grep -c " INFO " "$LOGFILE")
WARNING_COUNT=$(grep -c " WARNING " "$LOGFILE")
ERROR_COUNT=$(grep -c " ERROR " "$LOGFILE")

# Get most recent ERROR message
RECENT_ERROR=$(grep " ERROR " "$LOGFILE" | tail -n 1)

# Generate report file with date
DATE=$(date +"%Y-%m-%d")
REPORT_FILE="logsummary_${DATE}.txt"

# Display results
echo "Total log entries: $TOTAL_ENTRIES"
echo "INFO messages: $INFO_COUNT"
echo "WARNING messages: $WARNING_COUNT"
echo "ERROR messages: $ERROR_COUNT"

if [ -n "$RECENT_ERROR" ]; then
    echo "Most recent ERROR:"
    echo "$RECENT_ERROR"
else
    echo "No ERROR messages found."
fi

# Write report file
{
    echo "Log Summary Report - $DATE"
    echo "--------------------------"
    echo "Total log entries: $TOTAL_ENTRIES"
    echo "INFO messages: $INFO_COUNT"
    echo "WARNING messages: $WARNING_COUNT"
    echo "ERROR messages: $ERROR_COUNT"
    echo
    echo "Most recent ERROR:"
    if [ -n "$RECENT_ERROR" ]; then
        echo "$RECENT_ERROR"
    else
        echo "No ERROR messages found."
    fi
} > "$REPORT_FILE"

echo "Report generated: $REPORT_FILE"
