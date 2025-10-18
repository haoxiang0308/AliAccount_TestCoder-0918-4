#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
"""

import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Database user
        password (str): Database password
        port (int): Database port (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish the connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        sys.exit(1)

def execute_query(connection, query):
    """
    Execute a query on the given connection
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        results: Query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        results = cursor.fetchall()
        cursor.close()
        return results
        
    except psycopg2.Error as error:
        print(f"Error executing query: {error}")
        return None

def main():
    """
    Main function demonstrating PostgreSQL connection
    """
    # Database connection parameters (you'll need to update these)
    db_config = {
        'host': 'localhost',      # Replace with your host
        'database': 'your_db',    # Replace with your database name
        'user': 'your_user',      # Replace with your username
        'password': 'your_pass',  # Replace with your password
        'port': 5432              # Default PostgreSQL port
    }
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(**db_config)
    
    # Example: Execute a simple query
    query = "SELECT version();"
    results = execute_query(conn, query)
    
    if results:
        print("Query result:")
        for row in results:
            print(row)
    
    # Close the connection
    if conn:
        conn.close()
        print("PostgreSQL connection closed.")

if __name__ == "__main__":
    main()