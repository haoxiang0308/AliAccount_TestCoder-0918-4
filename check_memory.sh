#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
cat /proc/meminfo
echo ""
echo "Top 5 processes by memory usage:"
echo "--------------------------------"
ps aux --sort=-%mem | head -6