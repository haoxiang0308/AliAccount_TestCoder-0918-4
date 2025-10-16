import redis
import sys

def set_redis_key_value():
    """
    Connects to Redis and sets a key-value pair.
    """
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "example_key"
        value = "example_value"
        
        result = r.set(key, value)
        
        if result:
            print(f"Successfully set key '{key}' with value '{value}'")
        else:
            print(f"Failed to set key '{key}'")
            
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{key}': {retrieved_value}")
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please make sure Redis server is running.")
        return False
    except Exception as e:
        print(f"An error occurred: {e}")
        return False
    
    return True

if __name__ == "__main__":
    set_redis_key_value()