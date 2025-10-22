import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_macro_to_random_vba():
    """Copy the macro to a randomly named .vba file"""
    source_file = "format_excel_macro.bas"
    random_filename = generate_random_vba_filename()
    
    # Copy the file with the random name
    shutil.copy(source_file, random_filename)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_vba_file = copy_macro_to_random_vba()