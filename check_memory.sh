#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information"
echo "========================"
echo

# Display memory information
echo "Memory information (in human-readable format):"
free -h
echo

# Alternative memory information from /proc/meminfo
echo "Detailed memory information from /proc/meminfo:"
echo "Total Memory: $(grep MemTotal /proc/meminfo | awk '{print $2, $3}')"
echo "Free Memory: $(grep MemFree /proc/meminfo | awk '{print $2, $3}')"
echo "Available Memory: $(grep MemAvailable /proc/meminfo | awk '{print $2, $3}')"
echo "Used Memory: $(( $(grep MemTotal /proc/meminfo | awk '{print $2}') - $(grep MemFree /proc/meminfo | awk '{print $2}') )) KB"
echo

# Calculate and display memory usage percentage
total_mem=$(grep MemTotal /proc/meminfo | awk '{print $2}')
free_mem=$(grep MemFree /proc/meminfo | awk '{print $2}')
used_mem=$((total_mem - free_mem))
mem_percentage=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)

echo "Memory Usage Percentage: $mem_percentage%"