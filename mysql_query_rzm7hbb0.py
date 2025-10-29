#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def execute_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # These can be modified or loaded from environment variables
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        
        # Create connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"
            
            # Execute the query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            print("Records:")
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


def execute_custom_select_query(query, params=None):
    """
    Executes a custom SELECT query with optional parameters
    
    Args:
        query (str): The SELECT query to execute
        params (tuple, optional): Parameters for the query
    
    Returns:
        list: Query results
    """
    connection = None
    cursor = None
    results = []
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        
        # Create connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            cursor.execute(query, params or ())
            
            results = cursor.fetchall()
            column_names = [desc[0] for desc in cursor.description]
            
            print(f"Query executed successfully: {query}")
            print(f"Columns: {column_names}")
            print(f"Number of rows returned: {len(results)}")
            
    except Error as e:
        print(f"Error executing query: {e}")
        
    finally:
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            
    return results


if __name__ == "__main__":
    print("MySQL SELECT Query Executor")
    print("-" * 30)
    
    # Execute default query
    execute_select_query()
    
    print("\n" + "-" * 30)
    print("Example of custom query execution:")
    
    # Example of executing a custom query
    custom_query = "SHOW TABLES;"
    results = execute_custom_select_query(custom_query)
    
    if results:
        for row in results:
            print(row)