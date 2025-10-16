import os
import random
import string

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters (letters and digits)
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"macro_{random_string}.vba"

def copy_vba_macro_with_random_name():
    """Copy the template VBA macro to a file with a random name"""
    template_file = "format_macro_template.vba"
    random_filename = generate_random_vba_filename()
    
    # Read the template file
    with open(template_file, 'r') as f:
        vba_content = f.read()
    
    # Write to the new file with random name
    with open(random_filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    copy_vba_macro_with_random_name()