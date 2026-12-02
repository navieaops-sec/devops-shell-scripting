#!/bin/bash

# Disk Usage Monitoring Script

THRESHOLD=80

echo "===== DISK USAGE MONITORING ====="

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Root Filesystem Usage: ${DISK_USAGE}%"
echo "Alert Threshold: ${THRESHOLD}%"

if [ "$DISK_USAGE" -ge "$THRESHOLD" ]; then
    echo "WARNING: Disk usage is HIGH!"
    echo "Action Required: Investigate disk utilization."
    exit 1
else
    echo "HEALTHY: Disk usage is within limits."
    exit 0
fi
