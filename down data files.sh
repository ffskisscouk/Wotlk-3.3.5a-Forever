#!/bin/bash

# Create Data folder if it doesn't exist
DATA_DIR="$(dirname "$0")/Data"
mkdir -p "$DATA_DIR"

FILES=(
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/extras/patch-A.mpq"
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/patch-B.mpq"
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/patch-D.mpq"
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/patch-E.mpq"
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/patch-N.mpq"
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/extras/patch-S.mpq"
)

for URL in "${FILES[@]}"; do
    FILENAME="$(basename "$URL")"
    DESTINATION="$DATA_DIR/$FILENAME"

    if [ -f "$DESTINATION" ]; then
        echo "Skipping $FILENAME (already exists)"
        continue
    fi

    echo ""
    echo "Downloading $FILENAME..."

    if curl \
        --location \
        --progress-bar \
        --output "$DESTINATION" \
        "$URL"; then

        echo "Completed $FILENAME"
    else
        echo "Failed $FILENAME"
        rm -f "$DESTINATION"
    fi
done

echo ""
echo "All downloads processed."