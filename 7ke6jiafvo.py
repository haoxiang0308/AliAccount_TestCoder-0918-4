import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assuming it's running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or connect to a database
db = client['sample_database']

# Create or connect to a collection
collection = db['sample_collection']

# Document to insert
document = {
    'name': 'John Doe',
    'age': 30,
    'email': 'john.doe@example.com',
    'city': 'New York',
    'timestamp': '2023-11-02'
}

# Insert the document
result = collection.insert_one(document)

print(f'Document inserted with ID: {result.inserted_id}')

# Close the connection
client.close()
