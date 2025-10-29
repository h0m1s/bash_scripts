#!/bin/bash
if [[ $# -eq 1 ]]; then
    if [[ "$1" =~ ^[+-]?[0-9]+(\.[0-9]+)?$ ]]; then
        echo "Not correct argument"
    else
        echo "$1"
    fi
else
    echo "Usage: $0 <text>"
fi

