#!/bin/bash

HOSTNAME=$(hostname)
TIMEZONE=$(timedatectl | awk '/Time zone:/ {
    offset = substr($5,1,3); 
    print $3, "UTC", offset+0
}')
USER=$(whoami)
OS=$(uname -srm)
DATE=$(date +"%d %B %Y %T")
UPTIME=$(uptime -p | cut -d ' ' -f2-)
UPTIME_SEC=$(awk '{print int($1)}' /proc/uptime)
IP=$(hostname -I | awk '{print $1}')
MASK=$(ifconfig | awk '/netmask/ {print $4; exit}')
GATEWAY=$(ip route |grep default | awk '{print $3}')
RAM_TOTAL=$(free -b | awk '/Mem:/ {printf "%.3f GB\n", $2/1024/1024/1024}')
RAM_USED=$(free -b | awk '/Mem:/ {printf "%.3f GB\n", $3/1024/1024/1024}')
RAM_FREE=$(free -b | awk '/Mem:/ {printf "%.3f GB\n", $4/1024/1024/1024}')
SPACE_ROOT=$(df -B1 / | awk 'NR==2 {printf "%.2f MB\n", $2/1024/1024}')
SPACE_ROOT_USED=$(df -B1 / | awk 'NR==2 {printf "%.2f MB\n", $3/1024/1024}')
SPACE_ROOT_FREE=$(df -B1 / | awk 'NR==2 {printf "%.2f MB\n", $4/1024/1024}')