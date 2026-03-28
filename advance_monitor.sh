#!/bin/bash

while true
do
clear

echo -e "\e[32m==============================\e[0m"
echo -e "\e[32m     SYSTEM MONITOR MENU\e[0m"
echo -e "\e[32m==============================\e[0m"

echo "1. CPU Usage"
echo "2. RAM Usage"
echo "3. Disk Usage"
echo "4. System Uptime"
echo "5. Top Processes"
echo "6. Full Report"
echo "0. Exit"

echo -e "\nEnter your choice: "
read choice

case $choice in

1)
    echo -e "\n\e[33mCPU Usage:\e[0m"
    top -bn1 | grep "Cpu"
    ;;

2)
    echo -e "\n\e[33mRAM Usage:\e[0m"
    free -h
    ;;

3)
    echo -e "\n\e[33mDisk Usage:\e[0m"
    df -h
    ;;

4)
    echo -e "\n\e[33mSystem Uptime:\e[0m"
    uptime
    ;;

5)
    echo -e "\n\e[31mTop 5 Processes:\e[0m"
    ps -eo pid,cmd,%cpu,%mem --sort=-%cpu | head -n 6
    ;;

6)
    echo -e "\n\e[33mFull System Report:\e[0m"
    top -bn1 | grep "Cpu"
    free -h
    df -h
    uptime
    ps -eo pid,cmd,%cpu,%mem --sort=-%cpu | head -n 6
    ;;

0)
    echo "Exiting..."
    exit
    ;;

*)
    echo "Invalid choice!"
    ;;

esac

# 🔥 CPU Alert System
cpu=$(top -bn1 | grep "Cpu" | awk '{print $2}' | cut -d'.' -f1)

if [ "$cpu" -gt 80 ]; then
    echo -e "\n\e[31m⚠️ WARNING: High CPU Usage! ($cpu%)\e[0m"
fi

echo -e "\nPress Enter to continue..."
read

done