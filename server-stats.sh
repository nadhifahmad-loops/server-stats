#!/bin/bash

echo "===================================="
echo "      SERVER PERFORMANCE STATS"
echo "===================================="
echo

# ==========================
# CPU Usage
# ==========================
cpu_usage=$(top -bn1 | awk '/Cpu\(s\)/ {printf "%.1f", 100 - $8}')

echo "CPU Usage"
echo "---------"
echo "Total CPU Usage : ${cpu_usage}%"
echo

# ==========================
# Memory Usage
# ==========================
read total_mem used_mem free_mem <<< $(free -m | awk '/Mem:/ {print $2, $3, $4}')

memory_percentage=$(awk "BEGIN {printf \"%.2f\", ($used_mem/$total_mem)*100}")

echo "Memory Usage"
echo "------------"
echo "Total Memory : ${total_mem} MB"
echo "Used Memory  : ${used_mem} MB (${memory_percentage}%)"
echo "Free Memory  : ${free_mem} MB"
echo

# ==========================
# Disk Usage
# ==========================
read disk_total disk_used disk_free disk_percentage <<< $(df -h / | awk 'NR==2 {print $2, $3, $4, $5}')

echo "Disk Usage"
echo "----------"
echo "Total Disk : ${disk_total}"
echo "Used Disk  : ${disk_used} (${disk_percentage})"
echo "Free Disk  : ${disk_free}"
echo

# ==========================
# Top 5 CPU Processes
# ==========================
echo "Top 5 Processes by CPU Usage"
echo "----------------------------"
ps -eo pid,user,comm,%cpu --sort=-%cpu | head -6
echo

# ==========================
# Top 5 Memory Processes
# ==========================
echo "Top 5 Processes by Memory Usage"
echo "-------------------------------"
ps -eo pid,user,comm,%mem --sort=-%mem | head -6