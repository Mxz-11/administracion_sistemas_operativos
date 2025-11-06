#!/bin/bash

DEST_DIR="$HOME/etc_backup"
mkdir -p "$DEST_DIR"

for file in /etc/*; do
    if [ -f "$file" ]; then
        cp "$file" "$DEST_DIR"
    fi
done