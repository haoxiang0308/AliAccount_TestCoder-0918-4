import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_macro_to_random_file():
    """Copy the macro to a randomly named .vba file"""
    # Read the original macro content
    with open('format_excel_macro.vba', 'r') as original_file:
        macro_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    
    # Write the content to the new random filename
    with open(random_filename, 'w') as random_file:
        random_file.write(macro_content)
    
    print(f"Macro saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_file = copy_macro_to_random_file()