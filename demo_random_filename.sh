#!/bin/bash

# This script demonstrates how the Terraform configuration
# generates a random filename and saves content to it

# Generate a random filename using timestamp and process ID (similar to Terraform)
RANDOM_FILE="public_ip_$(date +%s)_$$.txt"

# Simulate a public IP (since we're not actually running Terraform)
PUBLIC_IP="203.0.113.25"

# Save the IP to the randomly named file
echo "$PUBLIC_IP" > "$RANDOM_FILE"

echo "Public IP ($PUBLIC_IP) saved to: $RANDOM_FILE"

# List the created file
ls -la public_ip_*.txt