import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with timestamp for uniqueness
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"excel_formatter_{random_string}_{timestamp}.vba"

def copy_macro_to_random_vba():
    """Copy the macro content to a randomly named .vba file"""
    # Read the original macro file
    with open('/workspace/format_excel_macro.bas', 'r') as original_file:
        macro_content = original_file.read()
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    random_file_path = os.path.join('/workspace', random_filename)
    
    # Write the macro content to the new random filename
    with open(random_file_path, 'w') as random_file:
        random_file.write(macro_content)
    
    print(f"VBA macro saved to: {random_file_path}")
    return random_file_path

if __name__ == "__main__":
    random_vba_file = copy_macro_to_random_vba()