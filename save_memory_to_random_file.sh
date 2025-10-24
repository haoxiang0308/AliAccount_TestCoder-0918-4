#!/bin/bash

# Script to execute memory check and save to a randomly named file

# Generate a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Execute the memory check script and save output to the random file
echo "Memory Usage Information" > "$random_filename"
echo "========================" >> "$random_filename"
echo "" >> "$random_filename"

# Add memory information to the file
echo "Memory information (in human-readable format):" >> "$random_filename"
free -h >> "$random_filename"
echo "" >> "$random_filename"

# Add detailed memory information to the file
echo "Detailed memory information from /proc/meminfo:" >> "$random_filename"
echo "Total Memory: $(grep MemTotal /proc/meminfo | awk '{print $2, $3}')" >> "$random_filename"
echo "Free Memory: $(grep MemFree /proc/meminfo | awk '{print $2, $3}')" >> "$random_filename"
echo "Available Memory: $(grep MemAvailable /proc/meminfo | awk '{print $2, $3}')" >> "$random_filename"
used_calc=$(( $(grep MemTotal /proc/meminfo | awk '{print $2}') - $(grep MemFree /proc/meminfo | awk '{print $2}') ))
echo "Used Memory: $used_calc KB" >> "$random_filename"
echo "" >> "$random_filename"

# Calculate and add memory usage percentage
total_mem=$(grep MemTotal /proc/meminfo | awk '{print $2}')
free_mem=$(grep MemFree /proc/meminfo | awk '{print $2}')
used_mem=$((total_mem - free_mem))
mem_percentage=$((used_mem * 100 / total_mem))

echo "Memory Usage Percentage: $mem_percentage%" >> "$random_filename"

echo "Memory usage information has been saved to: $random_filename"