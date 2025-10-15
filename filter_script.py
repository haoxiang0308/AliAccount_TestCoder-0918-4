import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'New York', 'London', 'Paris', 'Tokyo'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: people older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Save the filtered DataFrame to a randomly named .py file
random_filename = generate_random_filename()

# Create the content for the new file
file_content = f'''# This file was generated with filtered DataFrame data
import pandas as pd

# Filtered DataFrame (Age > 28)
data = {filtered_df.to_dict('records')}

filtered_df = pd.DataFrame(data)

print("Filtered DataFrame loaded from {random_filename}:")
print(filtered_df)
'''

with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"\nFiltered DataFrame saved to {random_filename}")