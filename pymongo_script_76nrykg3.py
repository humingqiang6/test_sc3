#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into a MongoDB collection.
This script connects to a MongoDB instance and inserts a sample document.
"""

import pymongo
import random
import string
from datetime import datetime


def generate_random_document():
    """Generate a random document to insert into the collection."""
    # Create a random string for the name field
    random_name = ''.join(random.choices(string.ascii_letters, k=10))
    
    # Create a random number for the age field
    random_age = random.randint(18, 80)
    
    # Create a document with random data
    document = {
        "name": random_name,
        "age": random_age,
        "timestamp": datetime.now(),
        "description": f"Randomly generated document inserted at {datetime.now()}"
    }
    
    return document


def insert_document():
    """Connect to MongoDB and insert a document."""
    try:
        # Connect to MongoDB (assuming it's running locally on default port 27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Access a database (creates it if it doesn't exist)
        db = client["sample_database"]
        
        # Access a collection (creates it if it doesn't exist)
        collection = db["sample_collection"]
        
        # Generate a random document
        document = generate_random_document()
        
        # Insert the document into the collection
        result = collection.insert_one(document)
        
        print(f"Document inserted successfully with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")


if __name__ == "__main__":
    insert_document()
