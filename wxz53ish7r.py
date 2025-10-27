# Python script generated from API call
# API endpoint: https://jsonplaceholder.typicode.com/posts/1
# Response data:
{
  "userId": 1,
  "id": 1,
  "title": "sunt aut facere repellat provident occaecati excepturi optio reprehenderit",
  "body": "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"
}

# Example usage of the data
def process_api_data():
    """Process the API response data"""
    data = {"userId": 1, "id": 1, "title": "sunt aut facere repellat provident occaecati excepturi optio reprehenderit", "body": "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"}
    print("API Response:")
    for key, value in data.items():
        print(f"{key}: {value}")
    
    return data

if __name__ == "__main__":
    process_api_data()
