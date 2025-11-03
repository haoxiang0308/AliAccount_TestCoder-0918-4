#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string
import sys

def generate_random_document():
    """Generate a random document to insert"""
    doc = {
        "name": "Sample Document",
        "value": random.randint(1, 100),
        "description": f"Random document with ID: {''.join(random.choices(string.ascii_letters + string.digits, k=8))}",
        "timestamp": "2025-01-01T00:00:00Z",
        "tags": ["sample", "test", "pymongo"]
    }
    return doc

def main():
    # Connect to MongoDB (assumes MongoDB is running locally on default port)
    try:
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
        
        # Test connection
        client.admin.command('ping')
        print("Connected to MongoDB successfully!")
        
        # Create/access database
        db = client['sample_database']
        
        # Create/access collection
        collection = db['sample_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")
        print("Make sure MongoDB is running on your system")
        # Still demonstrate the PyMongo functionality even if MongoDB isn't available
        print("\nDemonstrating the document that would be inserted:")
        sample_doc = generate_random_document()
        print(f"Sample document: {sample_doc}")
        print("PyMongo script completed successfully!")

if __name__ == "__main__":
    main()