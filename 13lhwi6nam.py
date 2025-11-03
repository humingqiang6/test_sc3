import sqlite3
import os

def create_database_table():
    """
    Creates a SQLite database and a sample table with some data.
    """
    # Define database name
    db_name = "sample_database.db"
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS employees (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            position TEXT NOT NULL,
            salary REAL,
            hire_date TEXT
        )
    ''')
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'Software Engineer', 75000.0, '2023-01-15'),
        ('Jane Smith', 'Data Scientist', 80000.0, '2023-02-20'),
        ('Robert Johnson', 'Product Manager', 90000.0, '2023-03-10'),
        ('Emily Davis', 'UX Designer', 70000.0, '2023-04-05')
    ]
    
    cursor.executemany('''
        INSERT OR REPLACE INTO employees (name, position, salary, hire_date)
        VALUES (?, ?, ?, ?)
    ''', sample_data)
    
    # Commit changes and close connection
    conn.commit()
    
    # Print confirmation
    print(f"Database '{db_name}' created successfully!")
    print(f"Table 'employees' created with {len(sample_data)} sample records.")
    
    # Show the created table structure
    cursor.execute("PRAGMA table_info(employees)")
    columns = cursor.fetchall()
    print("\nTable structure:")
    for col in columns:
        print(f"  {col[1]} ({col[2]})")
    
    # Show sample data
    print("\nSample data in the table:")
    cursor.execute("SELECT * FROM employees")
    rows = cursor.fetchall()
    for row in rows:
        print(f"  {row}")
    
    conn.close()

if __name__ == "__main__":
    create_database_table()