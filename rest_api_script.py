import requests
import random
import string
import os

def call_rest_api_and_save():
    """
    Function to call a REST API and save the response to a randomly named .py file
    """
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Get the API response data
        data = response.json()
        
        # Generate a random filename with .py extension
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Write the API response to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(f"# Data from API call to {api_url}\n")
            file.write("# This file was randomly generated\n\n")
            file.write("api_response = ")
            file.write(repr(data))
            file.write("\n\n# End of API response\n")
        
        print(f"API call successful!")
        print(f"Response saved to: {random_filename}")
        print(f"Response data: {data}")
        
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"Error saving file: {e}")
        return None

if __name__ == "__main__":
    call_rest_api_and_save()