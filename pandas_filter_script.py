import pandas as pd
import random
import string
import os

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration"""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
    }
    return pd.DataFrame(data)

def filter_dataframe(df):
    """Filter the DataFrame based on certain conditions"""
    # Filter for people older than 28 and salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    return filtered_df

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"filtered_data_{random_string}{extension}"

def save_filtered_to_py(filtered_df, filename):
    """Save the filtered DataFrame to a Python file"""
    with open(filename, 'w') as f:
        f.write("# Filtered DataFrame saved as Python code\n\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data for the filtered DataFrame\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Create DataFrame from the data\n")
        f.write("filtered_df = pd.DataFrame(filtered_data)\n\n")
        f.write("# Display the filtered DataFrame\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(filtered_df)\n")

def main():
    print("Creating sample DataFrame...")
    original_df = create_sample_dataframe()
    print("Original DataFrame:")
    print(original_df)
    print()
    
    print("Filtering DataFrame (Age > 28 and Salary > 55000)...")
    filtered_df = filter_dataframe(original_df)
    print("Filtered DataFrame:")
    print(filtered_df)
    print()
    
    print("Generating random filename...")
    random_filename = generate_random_filename()
    print(f"Random filename: {random_filename}")
    
    print("Saving filtered DataFrame to Python file...")
    save_filtered_to_py(filtered_df, random_filename)
    print(f"Saved filtered DataFrame to {random_filename}")
    
    # Verify the file was created
    if os.path.exists(random_filename):
        print(f"File {random_filename} successfully created!")
    else:
        print("Error: File was not created!")

if __name__ == "__main__":
    main()