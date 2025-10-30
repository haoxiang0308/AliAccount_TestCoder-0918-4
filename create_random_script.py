#!/usr/bin/env python3
"""
Script to save a PyMongo insertion script to a randomly named .py file
"""

import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # PyMongo script content
    pymongo_script = '''#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_collection_name():
    """Generate a random collection name"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(8))

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create a random database name
    db_name = 'test_db_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    db = client[db_name]
    
    # Create a random collection name
    collection_name = generate_random_collection_name()
    collection = db[collection_name]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-01-01T00:00:00Z"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Database: {db_name}")
    print(f"Collection: {collection_name}")
    
    # Verify the insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    insert_document()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(pymongo_script)
    
    print(f"PyMongo script saved to: {random_filename}")

if __name__ == "__main__":
    main()