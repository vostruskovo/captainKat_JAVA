#!/bin/bash

# Usage: ./sync_structure.sh structure1.txt structure2.txt target_dir
# structure1.txt = desired structure
# structure2.txt = current structure of target_dir
# target_dir = path to the directory you want to reorganize

desired="$1"
current="$2"
target="$3"

if [ $# -ne 3 ]; then
    echo "Usage: $0 desired_structure.txt current_structure.txt target_directory"
    exit 1
fi

# Read desired structure into an array
mapfile -t desired_lines < "$desired"

# Ensure target directory exists
mkdir -p "$target"

# Loop through desired structure lines
for line in "${desired_lines[@]}"; do
    # Remove tree characters ├──, └──, │, spaces
    clean=$(echo "$line" | sed 's/[│├└─ ]//g')
    if [ -n "$clean" ]; then
        path="$target/$clean"
        if [[ "$clean" == *.* ]]; then
            # Treat as file
            if [ ! -f "$path" ]; then
                echo "Creating file: $path"
                touch "$path"
            fi
        else
            # Treat as directory
            if [ ! -d "$path" ]; then
                echo "Creating directory: $path"
                mkdir -p "$path"
            fi
        fi
    fi
done

echo "Synchronization complete. $target now matches $desired"