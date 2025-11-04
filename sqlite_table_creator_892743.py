#!/usr/bin/env python3
"""
A Python script that creates a SQLite table in a database file.
"""

import sqlite3
import os
import random
import string

def create_random_table_name():
    """Generate a random table name."""
    letters = string.ascii_lowercase
    return 'table_' + ''.join(random.choice(letters) for i in range(8))

def create_sqlite_table():
    """Create a SQLite database and table."""
    # Generate random database name
    db_name = 'database_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Create a sample table with a few columns
    create_table_query = f"""
    CREATE TABLE {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        age INTEGER,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    """
    
    cursor.execute(create_table_query)
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35)
    ]
    
    insert_query = f"INSERT INTO {table_name} (name, email, age) VALUES (?, ?, ?)"
    cursor.executemany(insert_query, sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Database '{db_name}' created successfully!")
    print(f"Table '{table_name}' created with sample data.")
    print(f"Table contains {len(sample_data)} sample records.")
    
    return db_name, table_name

def show_table_contents(db_name, table_name):
    """Show the contents of the created table."""
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    cursor.execute(f"SELECT * FROM {table_name}")
    rows = cursor.fetchall()
    
    print(f"\nContents of table '{table_name}':")
    print("ID | Name | Email | Age | Created At")
    print("-" * 50)
    for row in rows:
        print(f"{row[0]} | {row[1]} | {row[2]} | {row[3]} | {row[4]}")
    
    conn.close()

if __name__ == "__main__":
    print("Creating SQLite table...")
    db_name, table_name = create_sqlite_table()
    show_table_contents(db_name, table_name)
    
    print(f"\nDatabase file created: {os.path.abspath(db_name)}")
    print(f"Script location: {os.path.abspath(__file__)}")