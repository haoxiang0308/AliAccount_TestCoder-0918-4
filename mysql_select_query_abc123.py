import mysql.connector
from mysql.connector import Error
import random
import string

def generate_random_table_name():
    """Generate a random table name for demonstration"""
    return 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def execute_mysql_select():
    """
    Connect to MySQL and execute a SELECT query
    """
    connection = None
    try:
        # Database connection parameters
        # Note: You'll need to update these with your actual MySQL server details
        config = {
            'host': 'localhost',  # Replace with your MySQL server host
            'database': 'testdb',  # Replace with your database name
            'user': 'root',  # Replace with your MySQL username
            'password': 'password',  # Replace with your MySQL password
            'port': 3306  # Default MySQL port
        }
        
        # Establish connection
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create a cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - replace with your actual table and columns
            select_query = "SELECT * FROM users LIMIT 10;"  # Modify this query as needed
            
            # Execute the query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Print the records
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close the connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()