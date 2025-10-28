import psutil
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .txt extension"""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.txt"

def get_processes_and_save():
    """Get list of processes and save to a file with random name"""
    # Generate random filename
    filename = generate_random_filename()
    
    # Get list of processes
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username', 'status']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Handle cases where process disappears or access is denied
            pass
    
    # Save processes to file
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Process List:\n")
        f.write(f"{'PID':<10} {'Name':<30} {'Username':<20} {'Status':<15}\n")
        f.write("-" * 80 + "\n")
        
        for proc in processes:
            pid = proc['pid'] if proc['pid'] else 'N/A'
            name = proc['name'] if proc['name'] else 'N/A'
            username = proc['username'] if proc['username'] else 'N/A'
            status = proc['status'] if proc['status'] else 'N/A'
            
            f.write(f"{pid:<10} {name:<30} {username:<20} {status:<15}\n")
    
    print(f"Process list saved to {filename}")

if __name__ == "__main__":
    get_processes_and_save()