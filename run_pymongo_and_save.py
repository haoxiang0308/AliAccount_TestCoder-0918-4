#!/usr/bin/env python3
"""
Script to run the PyMongo insert script and save it to a randomly named .py file.
"""

import subprocess
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    """Main function to execute the PyMongo script and save to random filename."""
    # Generate a random filename
    random_filename = generate_random_filename()
    
    print(f"Running PyMongo script and saving output as: {random_filename}")
    
    # Read the content of the original PyMongo script
    with open('/workspace/pymongo_insert_script.py', 'r') as original_file:
        script_content = original_file.read()
    
    # Write the content to the randomly named file
    with open(f'/workspace/{random_filename}', 'w') as random_file:
        random_file.write(script_content)
    
    print(f"PyMongo script saved to: /workspace/{random_filename}")
    
    # Optionally run the script to insert the document
    print("Running the PyMongo script to insert a document...")
    try:
        result = subprocess.run(['python3', '/workspace/pymongo_insert_script.py'], 
                              capture_output=True, text=True)
        print("Script output:")
        print(result.stdout)
        if result.stderr:
            print("Errors:")
            print(result.stderr)
    except Exception as e:
        print(f"Error running the script: {e}")

if __name__ == "__main__":
    main()