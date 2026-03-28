#!/bin/bash

clear

echo -e "\e[32m==============================\e[0m"
echo -e "\e[32m      LINUX SYSTEM MONITOR\e[0m"
echo -e "\e[32m==============================\e[0m"

# CPU Usage
echo -e "\n\e[33mCPU Usage:\e[0m"
top -bn1 | grep "Cpu"

# RAM Usage
echo -e "\n\e[33mRAM Usage:\e[0m"
free -h

# Disk Usage
echo -e "\n\e[33mDisk Usage:\e[0m"
df -h

# Uptime
echo -e "\n\e[33mSystem Uptime:\e[0m"
uptime

# Top Processes
echo -e "\n\e[31mTop 5 Processes (CPU):\e[0m"
ps -eo pid,cmd,%cpu,%mem --sort=-%cpu | head -n 6

echo -e "\n\e[32m==============================\e[0m"