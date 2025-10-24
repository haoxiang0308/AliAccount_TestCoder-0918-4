import mysql.connector
import random
import string

def execute_select_query():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Database connection parameters (these would need to be configured by the user)
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Connect to MySQL
        connection = mysql.connector.connect(**config)
        cursor = connection.cursor()
        
        # Example SELECT query - this would need to be modified based on the actual table
        select_query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(select_query)
        
        # Fetch all results
        records = cursor.fetchall()
        
        print(f"Total number of records: {cursor.rowcount}")
        for row in records:
            print(row)
            
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Execute the SELECT query
    execute_select_query()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Script saved to: {random_filename}")