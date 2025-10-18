import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# PyMongo script content
pymongo_script_content = '''import pymongo
import random
import string

# Create a random collection name
def generate_random_name():
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))

# Connect to MongoDB (assuming MongoDB is running locally on default port 27017)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create a random database name
    db_name = f"test_db_{generate_random_name()}"
    db = client[db_name]
    
    # Create a random collection name
    collection_name = f"test_collection_{generate_random_name()}"
    collection = db[collection_name]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "random_id": generate_random_name(),
        "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.admin.command('ping')['ok'] else None
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Database: {db_name}")
    print(f"Collection: {collection_name}")
    
    # Verify the insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Verified document: {inserted_doc}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please make sure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
'''

# Generate a random filename
random_filename = generate_random_filename()

# Write the PyMongo script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_script_content)

print(f"PyMongo script saved to: {random_filename}")
print("The script will insert a document into a MongoDB collection when executed.")