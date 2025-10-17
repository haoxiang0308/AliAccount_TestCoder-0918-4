import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and returns the response
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Print the response
        print("API Response Status Code:", response.status_code)
        print("API Response JSON:")
        print(json.dumps(response.json(), indent=2))
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None

def generate_random_filename():
    """
    Generates a random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

if __name__ == "__main__":
    api_data = call_rest_api()
    
    if api_data:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nSaving this script to: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as source_file:
            script_content = source_file.read()
        
        # Write the script content to the randomly named file
        with open(random_filename, 'w') as target_file:
            target_file.write(script_content)
        
        print(f"Script successfully saved to {random_filename}")