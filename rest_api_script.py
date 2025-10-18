import requests
import random
import string

def call_rest_api():
    """
    Function to call a REST API using the requests library.
    This example calls a public API to get random user data.
    """
    try:
        # Using JSONPlaceholder as an example public API
        url = "https://jsonplaceholder.typicode.com/users"
        response = requests.get(url)
        
        if response.status_code == 200:
            data = response.json()
            print(f"Successfully retrieved {len(data)} users from the API")
            return data
        else:
            print(f"Error: Received status code {response.status_code}")
            return None
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
        return None

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving script to: {random_filename}")
        
        # Save this script to a randomly named .py file
        with open(random_filename, 'w') as f:
            f.write('''import requests
import random
import string

def call_rest_api():
    """
    Function to call a REST API using the requests library.
    This example calls a public API to get random user data.
    """
    try:
        # Using JSONPlaceholder as an example public API
        url = "https://jsonplaceholder.typicode.com/users"
        response = requests.get(url)
        
        if response.status_code == 200:
            data = response.json()
            print(f"Successfully retrieved {len(data)} users from the API")
            return data
        else:
            print(f"Error: Received status code {response.status_code}")
            return None
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
        return None

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving script to: {random_filename}")
        
        # Here you could save data or another script to the random file
        # For this example, we'll just print the filename
        print("API call completed successfully!")
''')
        
        print(f"Script saved to {random_filename}")
    else:
        print("Failed to retrieve data from API")