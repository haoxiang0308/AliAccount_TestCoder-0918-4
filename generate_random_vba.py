import random
import string
import os
import shutil

def generate_random_filename(extension=".vba", length=10):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_letters + string.digits
    random_string = ''.join(random.choice(letters) for _ in range(length))
    return f"{random_string}{extension}"

def copy_vba_file_with_random_name(source_file):
    """Copy the VBA file with a random name."""
    random_filename = generate_random_filename()
    destination_path = os.path.join("/workspace", random_filename)
    
    # Copy the file to the new name
    shutil.copy2(source_file, destination_path)
    
    print(f"VBA macro copied to: {destination_path}")
    return destination_path

# Source file path
source_file = "/workspace/format_excel_macro.vba"

# Copy the file with a random name
random_file_path = copy_vba_file_with_random_name(source_file)

print(f"Successfully created VBA macro file: {random_file_path}")