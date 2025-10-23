import mysql.connector
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def execute_mysql_select():
    """
    Connect to MySQL and execute a SELECT query
    """
    connection = None
    try:
        # Establish connection to MySQL database
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query (replace with your table and columns)
            query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual query
            cursor.execute(query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Print the records
            print(f"Total number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
            return records
            
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None
        
    finally:
        # Close the connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    # Execute the SELECT query
    data = execute_mysql_select()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")
    
    # Get the source code of this script and save it to the randomly named file
    with open(__file__, 'r') as source_file:
        source_code = source_file.read()
    
    with open(random_filename, 'w') as f:
        f.write(source_code)
    
    print(f"Script saved to {random_filename}")