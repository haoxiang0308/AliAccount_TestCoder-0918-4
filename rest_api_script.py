import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API using the requests library
    """
    # Example API endpoint (JSONPlaceholder - a fake online REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print(f"Successfully connected to API. Status code: {response.status_code}")
            
            # Parse the JSON response
            data = response.json()
            
            # Print the first few items
            print("First 3 posts from the API:")
            for i, post in enumerate(data[:3]):
                print(f"Post {i+1}: {post['title']}")
            
            return data
        else:
            print(f"Error: Received status code {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
        return None

def save_to_random_file(content):
    """
    Function to save content to a randomly named .py file
    """
    # Generate a random filename
    random_filename = "random_script_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"
    
    try:
        with open(random_filename, 'w') as file:
            file.write(content)
        print(f"Content saved to {random_filename}")
        return random_filename
    except Exception as e:
        print(f"An error occurred while saving the file: {e}")
        return None

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        # Create content to save - this is a simplified version of our script
        script_content = '''# This is a randomly generated Python script based on API data
import requests
import json

# Example of API data retrieved:
api_data = {}
'''.format(json.dumps(api_data[:2], indent=2))  # Only save first 2 items to keep file size reasonable
        
        # Save to a randomly named file
        random_file_name = save_to_random_file(script_content)
        if random_file_name:
            print(f"Successfully created random file: {random_file_name}")
        else:
            print("Failed to create random file")
    else:
        print("Could not retrieve API data")