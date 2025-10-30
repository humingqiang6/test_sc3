from flask import Flask, jsonify
import json
import random

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify({"message": "Welcome to the Flask JSON API!"})

@app.route('/data')
def get_data():
    """Return sample JSON data"""
    sample_data = {
        "id": random.randint(1, 1000),
        "name": "Sample Item",
        "description": "This is a sample item returned as JSON",
        "value": round(random.uniform(1.0, 100.0), 2),
        "status": "active"
    }
    return jsonify(sample_data)

@app.route('/users')
def get_users():
    """Return a list of users as JSON"""
    users = [
        {"id": 1, "name": "Alice", "email": "alice@example.com"},
        {"id": 2, "name": "Bob", "email": "bob@example.com"},
        {"id": 3, "name": "Charlie", "email": "charlie@example.com"}
    ]
    return jsonify(users)

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)