#!/bin/bash
# Publish outlook markdown to website
# Usage: publish-outlook.sh "YYYYMMDD HH:MM am/pm MST/MDT" <markdown-file>

set -e

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 \"YYYYMMDD HH:MM am/pm MST/MDT\" <markdown-file>"
    echo "Example: $0 \"20260105 02:30 pm MST\" outlook-draft.md"
    exit 1
fi

DATETIME="$1"
SOURCE_FILE="$2"
DEST_DIR="/var/www/ubair-website/public/api/static/outlooks"

# Validate source file exists
if [ ! -f "$SOURCE_FILE" ]; then
    echo "Error: Source file '$SOURCE_FILE' not found"
    exit 1
fi

# Parse datetime: "YYYYMMDD HH:MM am/pm MST/MDT"
if ! echo "$DATETIME" | grep -qE '^[0-9]{8} [0-9]{2}:[0-9]{2} (am|pm) (MST|MDT)$'; then
    echo "Error: Invalid datetime format. Expected: YYYYMMDD HH:MM am/pm MST/MDT"
    echo "Example: 20260105 02:30 pm MST"
    exit 1
fi

# Extract components
YYYYMMDD=$(echo "$DATETIME" | awk '{print $1}')
TIME=$(echo "$DATETIME" | awk '{print $2}')
AMPM=$(echo "$DATETIME" | awk '{print $3}')
TZ=$(echo "$DATETIME" | awk '{print $4}')

# Convert to 24-hour format and remove colon
HOUR=$(echo "$TIME" | cut -d':' -f1)
MINUTE=$(echo "$TIME" | cut -d':' -f2)

# Convert to 24-hour format
if [ "$AMPM" = "pm" ] && [ "$HOUR" -ne 12 ]; then
    HOUR=$((HOUR + 12))
elif [ "$AMPM" = "am" ] && [ "$HOUR" -eq 12 ]; then
    HOUR=0
fi

# Format hour with leading zero if needed
HOUR=$(printf "%02d" $HOUR)
HHMM="${HOUR}${MINUTE}"

# Create filename: outlook_YYYYMMDD_HHMM.md
FILENAME="outlook_${YYYYMMDD}_${HHMM}.md"

echo "Publishing outlook..."
echo "  Source: $SOURCE_FILE"
echo "  Destination: $DEST_DIR/$FILENAME"
echo "  Datetime: $DATETIME"

# Copy file
sudo cp "$SOURCE_FILE" "$DEST_DIR/$FILENAME"

# Set ownership to www-data
sudo chown www-data:www-data "$DEST_DIR/$FILENAME"

# Set permissions
sudo chmod 644 "$DEST_DIR/$FILENAME"

echo "✓ Outlook published successfully!"
echo "  File: $FILENAME"
