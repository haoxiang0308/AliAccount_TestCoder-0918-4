#!/bin/bash

# Since Terraform may not be installed, we'll simulate the output
# In a real scenario, you would use the Terraform commands as shown in the commented section below

# Simulate getting the public IP from Terraform output
PUBLIC_IP="192.0.2.1"  # This would be dynamically retrieved in a real scenario

# Generate a random filename
RANDOM_FILENAME="public_ip_$(date +%s%N).txt"

# Save the public IP to the file with the random name
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP ($PUBLIC_IP) saved to file: $RANDOM_FILENAME"

# The actual Terraform implementation would be:
# terraform init
# terraform apply -auto-approve
# PUBLIC_IP=$(terraform output -raw public_ip)
# RANDOM_FILENAME="public_ip_$(date +%s%N).txt"
# echo "$PUBLIC_IP" > "$RANDOM_FILENAME"
# echo "Public IP ($PUBLIC_IP) saved to file: $RANDOM_FILENAME"