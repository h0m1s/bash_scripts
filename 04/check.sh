#!/bin/bash

if [[ -f config.txt ]]; then
    column1_background=$(grep '^column1_background=' config.txt | cut -d'=' -f2)
    column1_font_color=$(grep '^column1_font_color=' config.txt | cut -d'=' -f2)
    column2_background=$(grep '^column2_background=' config.txt | cut -d'=' -f2)
    column2_font_color=$(grep '^column2_font_color=' config.txt | cut -d'=' -f2)
fi

if [[ ! $column1_background =~ ^[1-6]$ ]]; then
    column1_background=1
    flag=1
fi

if [[ ! $column1_font_color =~ ^[1-6]$ ]]; then
    column1_font_color=2
    flag=$((flag + 1))
fi

if [[ ! $column2_background =~ ^[1-6]$ ]]; then
    column2_background=3
    flag=$((flag + 1))
fi

if [[ ! $column2_font_color =~ ^[1-6]$ ]]; then
    column2_font_color=4
    flag=$((flag + 1))
fi


if [[ "$column1_background" == "$column1_font_color" || "$column2_background" == "$column2_font_color" ]]; then
    echo "Error: background and text of one column must not match."
    echo "Repeat the script call with different parameters."
    exit 1
fi