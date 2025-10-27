# PowerShell script to get a list of processes and save to a file with a random name

# Get the list of processes
$processes = Get-Process

# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 1000000) + ".txt"

# Save the process list to the file
$processes | Out-File -FilePath $randomName

Write-Output "Process list saved to file: $randomName"