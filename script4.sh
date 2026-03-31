#!/bin/bash
# Script 4: Log File Analyzer
# Usage: ./log_analyzer.sh /var/log/messages [keyword]

LOGFILE=$1
KEYWORD=${2:-"error"}   # Default keyword is 'error'
COUNT=0

# Check if file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    exit 1
fi

# --- Do-while style retry if file is empty ---
ATTEMPTS=0
MAX_ATTEMPTS=3
while true; do
    if [ -s "$LOGFILE" ]; then
        break
    else
        if [ $ATTEMPTS -ge $MAX_ATTEMPTS ]; then
            echo "File is still empty after $MAX_ATTEMPTS attempts. Exiting."
            exit 1
        fi
        echo "File is empty. Waiting for data... (Attempt $((ATTEMPTS+1)))"
        sleep 2
        ATTEMPTS=$((ATTEMPTS + 1))
    fi
done
# --- Read file line by line ---
while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# --- Summary ---
echo "--------------------------------------"
echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE"
echo "--------------------------------------"

# --- Last 5 matching lines ---
echo "Last 5 matching lines:"
grep -i "$KEYWORD" "$LOGFILE" | tail -n 5
