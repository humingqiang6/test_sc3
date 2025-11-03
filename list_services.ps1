# PowerShell script to list running services and save to a file with random name
$runningServices = Get-Service | Where-Object {$_.Status -eq "Running"}
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
$runningServices | Out-File -FilePath $randomFileName
Write-Host "Running services saved to: $randomFileName"