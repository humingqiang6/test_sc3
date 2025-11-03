#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def connect_and_select():
    """
    Connect to MySQL database and execute a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Get database connection parameters from environment variables or use defaults
        host = os.getenv('MYSQL_HOST', 'localhost')
        database = os.getenv('MYSQL_DATABASE', 'testdb')
        user = os.getenv('MYSQL_USER', 'root')
        password = os.getenv('MYSQL_PASSWORD', 'password')
        port = int(os.getenv('MYSQL_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            port=port,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute a SELECT query (example - you can modify this as needed)
            select_query = "SELECT * FROM information_schema.tables WHERE table_schema = %s LIMIT 10;"
            cursor.execute(select_query, (database,))
            
            # Fetch results
            records = cursor.fetchall()
            
            # Print column names
            column_names = [i[0] for i in cursor.description]
            print("Column names:", column_names)
            
            # Print results
            print(f"Number of rows returned: {len(records)}")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")


if __name__ == "__main__":
    connect_and_select()