#!/bin/bash

echo "================================="
echo "       SERVER HEALTH CHECK       "
echo "================================="

echo "Hostname: $(hostname)"
echo "Uptime:"
uptime

echo "---------------------------------"
echo "CPU Load:"
top -bn1 | grep "load average"

echo "---------------------------------"
echo "Memory Usage:"
free -h

echo "---------------------------------"
echo "Disk Usage:"
df -h

echo "---------------------------------"
echo "Top 5 Memory Consuming Processes:"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6

echo "---------------------------------"
echo "Top 5 CPU Consuming Processes:"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6

echo "---------------------------------"
echo "Logged in Users:"
who

echo "---------------------------------"
echo "Network Connections:"
netstat -tulnp | head -n 10

echo "================================="
echo "Health Check Completed"
echo "================================="
