import redis
import sys

def set_redis_key():
    try:
        # Connect to Redis (default host is localhost, port 6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "my_key"
        value = "my_value"
        
        r.set(key, value)
        print(f"Set key '{key}' with value '{value}' in Redis")
        
        # Verify the key was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for key '{key}': {retrieved_value}")
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please make sure Redis server is running.")
        sys.exit(1)
    except Exception as e:
        print(f"An error occurred: {e}")
        sys.exit(1)

if __name__ == "__main__":
    set_redis_key()