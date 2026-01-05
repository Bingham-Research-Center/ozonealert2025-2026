#!/bin/bash
# Publish outlook markdown to website
# Usage: publish-outlook.sh YYYYMMDDHHMM <markdown-file>

set -e

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 YYYYMMDDHHMM <markdown-file>"
    echo "Example: $0 202601051430 outlook-draft.md"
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

# Validate datetime format: YYYYMMDDHHMM (12 digits)
if ! echo "$DATETIME" | grep -qE '^[0-9]{12}$'; then
    echo "Error: Invalid datetime format. Expected: YYYYMMDDHHMM (12 digits)"
    echo "Example: 202601051430"
    exit 1
fi

# Extract components
YYYYMMDD="${DATETIME:0:8}"
HHMM="${DATETIME:8:4}"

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
