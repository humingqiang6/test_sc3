#!/usr/bin/env python3
"""
Auto-generated Python script using PyMongo to insert a document.
"""

from pymongo import MongoClient

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client['sample_db']
        
        # Create/access collection
        collection = db['sample_collection']
        
        # Document to insert
        document = {
            'name': 'Jane Smith',
            'email': 'jane.smith@example.com',
            'age': 25,
            'city': 'San Francisco',
            'timestamp': '2023-11-02'
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({'_id': result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    insert_document()
