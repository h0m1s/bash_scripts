#!/bin/bash

save_to_file() {
    local content="$1"
    read -p "Save to file? (Y/N): " answer
    if [[ "$answer" == [Yy] ]]; then
        filename=$(date +"%d_%m_%y_%H_%M_%S.status")
        echo "$content" > "$filename"
        echo "File saved: $filename"
    else
        echo "Dont saved to file."
    fi
}