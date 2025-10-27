import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api_and_save_script():
    """Call a REST API and save the response to a randomly named .py file"""
    
    # Example API endpoint (JSONPlaceholder - a fake online REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API call
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Get the API response data
        api_data = response.json()
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Create content for the Python file
        file_content = f'''# Python script generated from API call
# API endpoint: {api_url}
# Response data:
{json.dumps(api_data, indent=2)}

# Example usage of the data
def process_api_data():
    """Process the API response data"""
    data = {json.dumps(api_data)}
    print("API Response:")
    for key, value in data.items():
        print(f"{{key}}: {{value}}")
    
    return data

if __name__ == "__main__":
    process_api_data()
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(file_content)
        
        print(f"Successfully created {random_filename} with API response data")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"Error creating file: {e}")
        return None

if __name__ == "__main__":
    filename = call_rest_api_and_save_script()
    if filename:
        print(f"Script saved as: {filename}")
    else:
        print("Failed to create the script file")