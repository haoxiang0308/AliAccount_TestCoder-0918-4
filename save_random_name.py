#!/usr/bin/env python3
"""
Script to save the API call script to a randomly named .py file
"""

import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # Read the content of the API call script
    with open('/workspace/api_call_script.py', 'r') as source_file:
        content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Write the content to the new random filename
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(content)
    
    print(f"API call script saved to randomly named file: {random_filepath}")

if __name__ == "__main__":
    main()