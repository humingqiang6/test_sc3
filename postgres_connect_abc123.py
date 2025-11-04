import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - update these with your actual database details
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("PostgreSQL database version:", db_version[0])
        
        # Additional example: List all tables
        cursor.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        tables = cursor.fetchall()
        print("Tables in the database:")
        for table in tables:
            print(f"  - {table[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print("PostgreSQL connection closed")

if __name__ == "__main__":
    conn, cur = connect_to_postgres()
    
    if conn and cur:
        print("Successfully connected to PostgreSQL database!")
        # Perform your database operations here
        
        # Close the connection
        close_connection(conn, cur)
    else:
        print("Failed to connect to PostgreSQL database")
        sys.exit(1)