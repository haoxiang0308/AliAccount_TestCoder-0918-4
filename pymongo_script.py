#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access a database
        db = client['sample_db']
        
        # Create/access a collection
        collection = db['sample_collection']
        
        # Create a sample document to insert
        document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'timestamp': '2023-01-01T00:00:00Z'
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return str(result.inserted_id)
    
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    inserted_id = insert_document()
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")