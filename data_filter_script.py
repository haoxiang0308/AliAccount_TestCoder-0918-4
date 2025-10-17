import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def create_and_filter_dataframe():
    """Create a sample DataFrame and filter it."""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank'],
        'Age': [25, 30, 35, 28, 22, 33],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 65000]
    }
    df = pd.DataFrame(data)
    
    # Filter the DataFrame: People older than 25
    filtered_df = df[df['Age'] > 25]
    
    return filtered_df

def save_filtered_data_to_random_file():
    """Save the filtered DataFrame to a randomly named .py file."""
    # Get the filtered DataFrame
    filtered_df = create_and_filter_dataframe()
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Create the content to save
    content = f'''# This file was generated with a filtered DataFrame
import pandas as pd

# Filtered DataFrame (people older than 25)
data = {filtered_df.to_dict('records')}

# Create DataFrame from the data
df = pd.DataFrame(data)
print("Filtered DataFrame:")
print(df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(content)
    
    print(f"Filtered DataFrame saved to: {random_filename}")
    print("Content:")
    print(content)
    
    return random_filename

if __name__ == "__main__":
    save_filtered_data_to_random_file()