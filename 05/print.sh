#!/bin/bash

echo "Total number of folders (including all nested ones) = $NUMBER_DIR"

echo "TOP 5 folders of maximum size arranged in descending order (path and size): "
if [[ -z "$DIR_TOP" ]]; then
    echo "No files found in $file_path"
else
    i=1
    while IFS=$'\t' read -r size path; do
        human_size=$(numfmt --to=iec --suffix=B "$size")
        echo "$i - $path, $human_size"
        i=$((i+1))
    done <<< "$DIR_TOP"
fi

echo "Total number of files = $NUMBER_FIL"
echo "Number of:"
echo "Configuration files (with the .conf extension) = $NUMBER_CONF"
echo "Text files = $NUMBER_TXT"
echo "Executable files = $NUMBER_EXE"
echo "Log files (with the extension .log) = $NUMBER_LOG"
echo "Archive files = $NUMBER_ARCHIVES"
echo "Symbolic links = $NUMBER_LINKS"


echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
if [[ -z "$FILE_TOP" ]]; then
    echo "No files found in $file_path"
else
    i=1
    while IFS=$'\t' read -r size path; do
        extension="${path##*.}"
        echo "$i - $path, $size, $extension"
        i=$((i+1))
    done <<< "$FILE_TOP"
fi

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
if [[ -z "$EXE_TOP" ]]; then
    echo "No executable files found in $file_path"
else 
    i=1
    while IFS=$'\t' read -r size path; do
        md5=$(sudo md5sum "$path" | awk '{print $1}')
        echo "$i - $path, $size, $md5"
        i=$((i+1))
    done <<< "$EXE_TOP"
fi