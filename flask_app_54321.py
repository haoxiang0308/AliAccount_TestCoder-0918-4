from flask import Flask, jsonify
import json

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    sample_data = {
        "message": "Hello, this is JSON data from Flask!",
        "status": "success",
        "data": {
            "id": 123,
            "name": "Sample Data",
            "items": ["item1", "item2", "item3"],
            "metadata": {
                "timestamp": "2023-01-01T00:00:00Z",
                "version": "1.0"
            }
        }
    }
    return jsonify(sample_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({"message": "Flask app is running!"})

if __name__ == '__main__':
    app.run(debug=True)