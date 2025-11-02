from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    # Generate some random data to return
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    data = {
        'id': random_id,
        'message': 'Hello from Flask!',
        'status': 'success',
        'data': {
            'items': ['item1', 'item2', 'item3'],
            'count': 3
        }
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask app!'})

if __name__ == '__main__':
    app.run(debug=True)