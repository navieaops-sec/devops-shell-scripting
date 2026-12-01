#!/bin/bash

# DevOps System Information Script

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Current User:"
whoami

echo "Hostname:"
hostname

echo "Current Date:"
date

echo "Operating System:"
grep PRETTY_NAME /etc/os-release

echo "System Uptime:"
uptime

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h

echo "CPU Information:"
nproc

echo "=================================="
echo "       SCRIPT COMPLETED"
echo "=================================="
