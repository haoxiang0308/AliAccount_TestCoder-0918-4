#!/usr/bin/env python3
"""
Python script to call a REST API using Requests library
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response"""
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        print(f"Status Code: {response.status_code}")
        print(f"Response: {json.dumps(response.json(), indent=2)}")
        
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file"""
    # Get the content of this script
    script_content = '''#!/usr/bin/env python3
"""
Python script to call a REST API using Requests library
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response"""
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        print(f"Status Code: {response.status_code}")
        print(f"Response: {json.dumps(response.json(), indent=2)}")
        
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def main():
    print("Calling REST API...")
    api_data = call_rest_api()
    
    if api_data:
        print("\\nSaving script to a randomly named file...")
        random_filename = generate_random_filename()
        
        # Write this script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

def main():
    print("Calling REST API...")
    api_data = call_rest_api()
    
    if api_data:
        print("\nSaving script to a randomly named file...")
        save_script_to_random_file()

if __name__ == "__main__":
    main()