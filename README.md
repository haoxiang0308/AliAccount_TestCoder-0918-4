# Terraform Public IP Output Configuration

This Terraform configuration demonstrates how to define an output for a public IP address and save it to a file with a random name.

## Configuration Overview

The configuration includes:

1. **AWS Provider**: Configured to work with AWS
2. **EC2 Instance**: A simple t2.micro instance to obtain a public IP
3. **Output Definition**: Exposes the public IP as an output variable
4. **File Saving**: Uses a null resource with local-exec provisioner to save the IP to a file with a random name

## Files

- `main.tf`: Contains the Terraform configuration
- `.terraform/`: Directory created after initialization (contains provider plugins)
- `.terraform.lock.hcl`: Lock file ensuring consistent provider versions

## How it Works

The configuration creates an AWS EC2 instance and captures its public IP. It then defines a `null_resource` with a `local-exec` provisioner that runs a shell command to:

1. Generate a random filename using timestamp and process ID: `public_ip_$(date +%s)_$$.txt`
2. Save the public IP to that file
3. Print a message indicating where the IP was saved

## Requirements to Run

To actually execute this configuration, you would need:

1. AWS credentials configured (via AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables, AWS credentials file, or IAM roles)
2. Appropriate permissions to create EC2 instances
3. Run these commands:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## Expected Output

After running `terraform apply`, you would see:
- The public IP as an output variable
- A file in the workspace directory with a name like `public_ip_1623456789_12345.txt` containing the public IP address

Note: After running `terraform destroy`, the created instance and output file would be removed.