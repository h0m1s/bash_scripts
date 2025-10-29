#!/bin/bash
start_time=$(date +%s%N)


if [[ ! $# -eq 1 ]]; then
    echo "Need only 1 parametr"
    exit 1;
fi

if [[ ! $1 =~ /$ ]]; then
  echo "Need / at end of path"
  exit 1;
fi

if [ ! -e "$1" ]; then
    echo "Path $path doesn't exist"
    exit 1;
fi

source ./data.sh

source ./print.sh

#Вывод времени
end_time=$(date +%s%N)
elapsed_ns=$((end_time - start_time))
elapsed_sec=$(awk "BEGIN {printf \"%.1f\", $elapsed_ns/1000000000}")
echo "Script execution time (in seconds) = $elapsed_sec"