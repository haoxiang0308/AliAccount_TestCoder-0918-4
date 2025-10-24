from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    data = {
        'message': 'Hello from Flask API!',
        'status': 'success',
        'data': {
            'id': 1,
            'name': 'Sample Data',
            'value': 42,
            'items': ['item1', 'item2', 'item3']
        }
    }
    return jsonify(data)

@app.route('/api/users', methods=['GET'])
def get_users():
    """Another route that returns JSON data"""
    users = {
        'users': [
            {'id': 1, 'name': 'Alice', 'email': 'alice@example.com'},
            {'id': 2, 'name': 'Bob', 'email': 'bob@example.com'},
            {'id': 3, 'name': 'Charlie', 'email': 'charlie@example.com'}
        ]
    }
    return jsonify(users)

if __name__ == '__main__':
    app.run(debug=True)