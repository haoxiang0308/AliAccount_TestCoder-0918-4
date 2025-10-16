import os
import random
import string

# Read the original VBA macro
with open('/workspace/format_excel_macro.vba', 'r') as file:
    vba_content = file.read()

# Generate a random filename with .vba extension
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
random_filename = f"/workspace/{random_name}.vba"

# Write the VBA content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(vba_content)

print(f"VBA macro saved to: {random_filename}")