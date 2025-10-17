import pandas as pd
import random
import string
import os

# Create a sample DataFrame for demonstration
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: Select people older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named .py file with proper format
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\n\n")
    
    # Convert DataFrame to a dictionary format that can be reconstructed
    df_dict = filtered_df.to_dict('dict')
    f.write("data = " + repr(df_dict) + "\n")
    f.write("filtered_df = pd.DataFrame(data)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")

# Verify by importing the saved file
print("\nVerifying the saved file:")
exec(open(random_filename).read())
print("Loaded DataFrame from saved file:")
print(filtered_df)