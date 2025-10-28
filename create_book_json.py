import json
import random

# Generate random filename
filename = f'book_{random.randint(1000, 9999)}.json'

# Create book data
book_data = {
    'title': 'The Art of Programming',
    'author': 'John Doe',
    'year': 2023,
    'genre': 'Computer Science',
    'pages': 350
}

# Write to JSON file
with open(filename, 'w') as f:
    json.dump(book_data, f, indent=2)

print(f'Created file: {filename}')