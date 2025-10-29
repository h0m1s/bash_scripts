#!/bin/bash

# Функция для цветного вывода
color_echo() {
    local label=$1
    local value=$2
    echo -e "\e[${BG[$column1_background]};${FG[$column1_font_color]}m$label\e[0m = \e[${BG[$column2_background]};${FG[$column2_font_color]}m$value\e[0m"
}

color_echo "HOSTNAME" "$HOSTNAME"
color_echo "TIMEZONE" "$TIMEZONE"
color_echo "USER" "$USER"
color_echo "OS" "$OS"
color_echo "DATE" "$DATE"
color_echo "UPTIME" "$UPTIME"
color_echo "UPTIME_SEC" "$UPTIME_SEC"
color_echo "IP" "$IP"
color_echo "MASK" "$MASK"
color_echo "GATEWAY" "$GATEWAY"
color_echo "RAM_TOTAL" "$RAM_TOTAL"
color_echo "RAM_USED" "$RAM_USED"
color_echo "RAM_FREE" "$RAM_FREE"
color_echo "SPACE_ROOT" "$SPACE_ROOT"
color_echo "SPACE_ROOT_USED" "$SPACE_ROOT_USED"
color_echo "SPACE_ROOT_FREE" "$SPACE_ROOT_FREE"

if [[ $flag -eq 4 ]]; then
    echo ""
    echo "Column 1 background = default (white)"
    echo "Column 1 font color = default (red)"
    echo "Column 2 background = default (green)"
    echo "Column 2 font color = default (blue)"
else
    echo ""
    echo "Column 1 background = $column1_background (${Name[$column1_background]})"
    echo "Column 1 font color = $column1_font_color (${Name[$column1_font_color]})"
    echo "Column 2 background = $column2_background (${Name[$column2_background]})"
    echo "Column 2 font color = $column2_font_color (${Name[$column2_font_color]})"
fi