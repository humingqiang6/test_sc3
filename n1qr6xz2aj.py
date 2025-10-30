# Auto-generated PyMongo script
# Document inserted with ID: 87435f31-4e10-4bad-bfe8-627b568bf21a

import pymongo

def connect_and_query():
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    db = client["sample_db"]
    collection = db["sample_collection"]
    
    # Find the inserted document
    document = collection.find_one({"_id": 87435f31-4e10-4bad-bfe8-627b568bf21a})
    print("Retrieved document:", document)
    
    client.close()

if __name__ == "__main__":
    connect_and_query()
