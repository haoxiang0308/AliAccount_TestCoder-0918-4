# This file was generated with a filtered DataFrame
import pandas as pd

# Filtered DataFrame (people older than 25)
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}, {'Name': 'Frank', 'Age': 33, 'City': 'Berlin', 'Salary': 65000}]

# Create DataFrame from the data
df = pd.DataFrame(data)
print("Filtered DataFrame:")
print(df)
