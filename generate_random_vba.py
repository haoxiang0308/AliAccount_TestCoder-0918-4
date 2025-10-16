import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"macro_{random_string}.vba"

def copy_vba_with_random_name():
    """Copy the VBA macro file with a random name"""
    source_file = "format_excel_macro.bas"
    random_filename = generate_random_vba_filename()
    
    # Copy the file with the new random name
    shutil.copy(source_file, random_filename)
    
    print(f"VBA macro saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_vba_file = copy_vba_with_random_name()