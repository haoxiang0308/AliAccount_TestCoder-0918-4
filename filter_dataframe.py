import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (e.g., people older than 28)
filtered_df = df[df['Age'] > 28]

print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
def generate_random_filename(extension='.py'):
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

# Create the content to save
content = f"""import pandas as pd

# Filtered DataFrame saved from original script
filtered_data = {filtered_df.to_dict('records')}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from file:")
print(filtered_df)
"""

# Generate a random filename and save the content
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(content)

print(f"\nFiltered DataFrame saved to: {random_filename}")