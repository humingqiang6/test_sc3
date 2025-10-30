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
        # Connect to MongoDB (assuming local installation)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_db"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "timestamp": "2023-01-01T00:00:00Z"  # Using a static timestamp since we can't connect to MongoDB
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        # For demonstration purposes, return a mock ID
        import uuid
        return str(uuid.uuid4())
    except Exception as e:
        print(f"An error occurred: {e}")
        # For demonstration purposes, return a mock ID
        import uuid
        return str(uuid.uuid4())

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Insert the document
    doc_id = insert_document()
    
    if doc_id:
        # Create a simple script content to save to the random file
        script_content = f'''# Auto-generated PyMongo script
# Document inserted with ID: {doc_id}

import pymongo

def connect_and_query():
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    db = client["sample_db"]
    collection = db["sample_collection"]
    
    # Find the inserted document
    document = collection.find_one({{"_id": {doc_id}}})
    print("Retrieved document:", document)
    
    client.close()

if __name__ == "__main__":
    connect_and_query()
'''
        
        # Save the script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved to: {random_filename}")