import sqlite3
import random
import string

def create_sqlite_table():
    """
    Creates a SQLite table with sample data.
    """
    # Generate a random database name
    db_name = ''.join(random.choices(string.ascii_lowercase + '0123456789', k=8)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = 'users'
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert some sample data
    sample_users = [
        ('Alice Johnson', 'alice@example.com', 28),
        ('Bob Smith', 'bob@example.com', 35),
        ('Charlie Brown', 'charlie@example.com', 22),
        ('Diana Prince', 'diana@example.com', 30),
        ('Eve Wilson', 'eve@example.com', 26)
    ]
    
    cursor.executemany(f'INSERT OR IGNORE INTO {table_name} (name, email, age) VALUES (?, ?, ?)', sample_users)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"SQLite table '{table_name}' created successfully in database '{db_name}'")
    print(f"Sample data inserted into the table.")

if __name__ == "__main__":
    create_sqlite_table()