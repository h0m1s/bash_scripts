#!/bin/bash

declare -A FG=( [1]=37 [2]=31 [3]=32 [4]=34 [5]=35 [6]=30 )
declare -A BG=( [1]=47 [2]=41 [3]=42 [4]=44 [5]=45 [6]=40 )

# Проверка на 4 параметра
if [[ $# -ne 4 ]]; then
    echo "Error: need 4 argumets in range 1 - 6."
    echo "Example: $0 1 3 4 5"
    exit 1
fi

# Проверка, что каждый аргумент число от 1 до 6
for arg in "$@"; do
    if ! [[ "$arg" =~ ^[1-6]$ ]]; then
        echo "Error: every argumnet its a number in range 1 - 6. You wrote '$arg'."
        exit 1
    fi
done

bg_label=$1
fg_label=$2
bg_value=$3
fg_value=$4

# Проверка совпадений
if [[ "$bg_label" == "$fg_label" || "$bg_value" == "$fg_value" ]]; then
    echo "Error: background and text of one column must not match."
    echo "Repeat the script call with different parameters."
    exit 1
fi


# Сбор данных
source ./data.sh

# Функция для цветного вывода
color_echo() {
    local label=$1
    local value=$2
    echo -e "\e[${BG[$bg_label]};${FG[$fg_label]}m$label\e[0m = \e[${BG[$bg_value]};${FG[$fg_value]}m$value\e[0m"
}

# Вывод всех переменных
source ./print.sh
