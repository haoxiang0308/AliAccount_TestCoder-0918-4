import pandas as pd
import random
import string
import pickle

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}
df = pd.DataFrame(data)

# Filter the DataFrame: people with age less than 30
filtered_df = df[df['Age'] < 30]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age < 30):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named file using proper Python representation
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n")
    f.write("import pandas as pd\n\n")
    # Use pandas to generate code that recreates the DataFrame
    f.write("data = {\n")
    for col in filtered_df.columns:
        f.write(f"    '{col}': {filtered_df[col].tolist()},\n")
    f.write("}\n")
    f.write("filtered_data = pd.DataFrame(data)\n")
    f.write("print('Filtered data:')\n")
    f.write("print(filtered_data)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")