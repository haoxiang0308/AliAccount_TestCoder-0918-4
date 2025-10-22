import psycopg2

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
