import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# PostgreSQL connection script content
postgres_script_content = '''import psycopg2

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Make sure to update the connection parameters according to your setup
    """
    try:
        # Connection parameters - update these according to your PostgreSQL setup
        connection = psycopg2.connect(
            host="localhost",          # Host address
            database="your_database",  # Database name
            user="your_username",      # Username
            password="your_password",  # Password
            port="5432"               # Port number (default is 5432)
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database")
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return False

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    success = connect_to_postgres()
    
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")
'''

# Generate a random filename
random_filename = generate_random_filename()

# Write the PostgreSQL script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(postgres_script_content)

print(f"PostgreSQL connection script saved to: {random_filename}")