#!/bin/bash

echo "===== System Health Monitor ====="

cpu=$(LC_ALL=C top -bn2 -d 1 | grep "Cpu(s)" | tail -1 | awk '{print int(100-$8)}')
memory=$(free | awk '/Mem:/ {print int(($2-$7)*100/$2)}')
disk=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')
processes=$(ps -e --no-headers | wc -l)

echo "CPU Usage: $cpu%"
echo "Memory Usage: $memory%"
echo "Disk Usage: $disk%"
echo "Total Processes: $processes"

if [ "$cpu" -gt 80 ]; then
    echo "ALERT: High CPU usage"
fi

if [ "$memory" -gt 80 ]; then
    echo "ALERT: High memory usage"
fi

if [ "$disk" -gt 80 ]; then
    echo "ALERT: High disk usage"
fi

if [ "$processes" -gt 100 ]; then
    echo "ALERT: High process count"
fi

echo "Health check completed."