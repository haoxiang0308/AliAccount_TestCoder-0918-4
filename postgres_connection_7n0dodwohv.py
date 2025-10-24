"""
Python script to connect to PostgreSQL using psycopg2
"""
import psycopg2
from psycopg2 import sql
import os

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Connection parameters can be provided via environment variables or hardcoded
    """
    try:
        # Connection parameters - these can be modified as needed
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),      # Database host
            'database': os.getenv('DB_NAME', 'postgres'),   # Database name
            'user': os.getenv('DB_USER', 'postgres'),       # Database user
            'password': os.getenv('DB_PASSWORD', 'password'), # Database password
            'port': os.getenv('DB_PORT', '5432')            # Database port
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Test the connection by executing a simple query
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

if __name__ == "__main__":
    connect_to_postgres()