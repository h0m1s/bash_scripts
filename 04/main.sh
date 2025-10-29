#!/bin/bash

declare -A FG=( [1]=37 [2]=31 [3]=32 [4]=34 [5]=35 [6]=30 )
declare -A BG=( [1]=47 [2]=41 [3]=42 [4]=44 [5]=45 [6]=40 )

declare -A Name=( [1]="white" [2]="red" [3]="green" [4]="blue" [5]="purple" [6]="black" )

#Проверки аргументов
source ./check.sh

# Сбор данных
source ./data.sh


# Вывод на экран
source ./print.sh

