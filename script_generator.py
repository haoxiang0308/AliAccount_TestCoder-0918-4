import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - for example, people older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content for the new .py file
script_content = f'''import pandas as pd

# This script was generated with a filtered DataFrame

data = {filtered_df.to_dict('records')}

df = pd.DataFrame(data)

print("Filtered DataFrame loaded from randomly named file:")
print(df)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"\nFiltered DataFrame saved to: {random_filename}")