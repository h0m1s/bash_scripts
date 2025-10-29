#!/bin/bash

file_path=$1
NUMBER_DIR=$(( $(sudo find "$file_path" -type d | wc -l) - 1 ))
NUMBER_FIL=$(sudo find "$file_path" -type f | wc -l)
NUMBER_CONF=$(sudo find "$file_path" -type f -name "*.conf" | wc -l)
NUMBER_TXT=$(sudo find "$file_path" -type f -name "*.txt" | wc -l)
NUMBER_EXE=$(sudo find "$file_path" -type f -name "*.exe" | wc -l)
NUMBER_LOG=$(sudo find "$file_path" -type f -name "*.log" | wc -l)
NUMBER_ARCHIVES=$(sudo find "$file_path" -type f \( \
    -name "*.tar" -o -name "*.tar.gz" -o -name "*.tgz" -o \
    -name "*.zip" -o -name "*.rar" -o -name "*.7z" \
\) | wc -l)
NUMBER_LINKS=$(sudo find "$file_path" -type l | wc -l)
DIR_TOP=$(sudo du --max-depth=1 "$file_path" | sort -nr | tail -n +2 | head -n 5)
FILE_TOP=$(sudo find "$file_path" -xdev -type f -exec du -sh {} ';' | sort -rh | head -n 10)
EXE_TOP=$(sudo find "$file_path" -type f -executable -exec du -sh {} ';' | sort -nr | head -n 10)