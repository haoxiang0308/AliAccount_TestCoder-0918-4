import os
import random
import string
import shutil

def generate_random_filename(extension=".hs"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def main():
    # Source file with the Haskell function
    source_file = "/workspace/list_length.hs"
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Copy the content to the random filename
    shutil.copy2(source_file, random_filepath)
    
    print(f"Haskell function saved to randomly named file: {random_filepath}")

if __name__ == "__main__":
    main()