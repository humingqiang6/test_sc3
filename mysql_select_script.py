import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query.
    Note: You'll need to update the connection parameters and query as needed.
    """
    try:
        # Database connection parameters - update these as needed
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Connect to MySQL
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor
            cursor = connection.cursor()
            
            # Execute SELECT query - update this query as needed
            query = "SELECT * FROM your_table LIMIT 10;"  # Modify this query
            cursor.execute(query)
            
            # Fetch results
            records = cursor.fetchall()
            
            # Print results
            print(f"Total number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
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
    # Execute the MySQL query
    execute_mysql_select()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Script saved as: {random_filename}")