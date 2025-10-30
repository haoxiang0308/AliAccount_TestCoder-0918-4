import sqlite3
import random
import string

def create_connection(db_file):
    """Create a database connection to the SQLite database specified by db_file"""
    conn = None
    try:
        conn = sqlite3.connect(db_file)
        print(f'Successfully connected to SQLite database: {db_file}')
    except sqlite3.Error as e:
        print(f'Error connecting to database: {e}')
    return conn

def create_table(conn):
    """Create a sample table in the SQLite database"""
    try:
        sql_create_table = """CREATE TABLE IF NOT EXISTS users (
                                id INTEGER PRIMARY KEY AUTOINCREMENT,
                                name TEXT NOT NULL,
                                email TEXT UNIQUE NOT NULL,
                                age INTEGER,
                                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                            );"""
        conn.cursor().execute(sql_create_table)
        print('Table "users" created successfully')
    except sqlite3.Error as e:
        print(f'Error creating table: {e}')

def main():
    # Generate a random database filename
    db_name = 'database_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Create a database connection
    conn = create_connection(db_name)
    
    if conn is not None:
        # Create the table
        create_table(conn)
        
        # Close the connection
        conn.close()
        print(f'Database connection closed. Database saved as: {db_name}')
    else:
        print('Error: Cannot create database connection')

if __name__ == '__main__':
    main()