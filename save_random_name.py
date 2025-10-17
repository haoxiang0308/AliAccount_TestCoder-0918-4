import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def save_file_with_random_name(original_file_path):
    """Read the original file and save it with a random name"""
    # Read the content of the original file
    with open(original_file_path, 'r') as original_file:
        content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the full path for the new file
    new_file_path = os.path.join('/workspace', random_filename)
    
    # Write the content to the new file
    with open(new_file_path, 'w') as new_file:
        new_file.write(content)
    
    print(f"File saved with random name: {new_file_path}")
    return new_file_path

if __name__ == "__main__":
    original_file = "/workspace/api_script.py"
    save_file_with_random_name(original_file)