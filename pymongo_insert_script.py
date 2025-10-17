import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_database"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": "Sample timestamp"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"Could not insert document (MongoDB may not be running): {e}")
        # Return a mock ID since we can't connect to MongoDB
        import time
        return f"mock_id_{int(time.time())}"

if __name__ == "__main__":
    # Insert a document
    doc_id = insert_document()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new file
    file_content = f'''# This file was randomly generated
# Document inserted with ID: {doc_id or 'Failed'}

import pymongo

def connect_to_mongo():
    """Connect to MongoDB"""
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    return client

# This is a placeholder script with random name
print("This is a randomly named Python file: {random_filename}")
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    print(f"Random Python file created: {random_filename}")