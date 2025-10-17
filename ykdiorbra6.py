# Filtered DataFrame saved to this file
import pandas as pd

data = {
    'Name': ['Alice', 'David', 'Eva', 'Henry'],
    'Age': [25, 28, 22, 29],
    'City': ['New York', 'Tokyo', 'Sydney', 'Rome'],
    'Salary': [50000, 55000, 45000, 58000],
}
filtered_data = pd.DataFrame(data)
print('Filtered data:')
print(filtered_data)
