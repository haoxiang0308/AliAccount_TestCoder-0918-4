import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame - for example, people older than 29
filtered_df = df[df['Age'] > 29]

print("Filtered DataFrame (Age > 29):")
print(filtered_df)
print("\n")

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content for the new Python file
file_content = f'''# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame (Age > 29)
data = {filtered_df.to_dict('records')}

filtered_df = pd.DataFrame(data)

print("Filtered DataFrame loaded from {random_filename}:")
print(filtered_df)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"Filtered DataFrame saved to {random_filename}")