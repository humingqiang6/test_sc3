#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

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
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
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

def create_random_py_file():
    """Create a new Python file with random name containing the insert script."""
    random_filename = generate_random_filename()
    
    script_content = '''#!/usr/bin/env python3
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
        client = MongoClient(\'mongodb://localhost:27017/\')
        
        # Create/access database
        db = client[\'sample_db\']
        
        # Create/access collection
        collection = db[\'sample_collection\']
        
        # Document to insert
        document = {
            \'name\': \'Jane Smith\',
            \'email\': \'jane.smith@example.com\',
            \'age\': 25,
            \'city\': \'San Francisco\',
            \'timestamp\': \'2023-11-02\'
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({\'_id\': result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    insert_document()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created new Python file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Inserting document into MongoDB...")
    doc_id = insert_document()
    
    if doc_id:
        print("\\nCreating randomly named Python file...")
        random_file = create_random_py_file()
        print(f"Successfully created {random_file} with PyMongo insert functionality")
    else:
        print("Failed to insert document, but creating random file anyway...")
        random_file = create_random_py_file()
        print(f"Created {random_file}")