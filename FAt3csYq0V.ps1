# 获取当前用户信息的PowerShell脚本
$userInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    HomeDirectory = $env:USERPROFILE
    CurrentDirectory = Get-Location
    DateTime = Get-Date
}

# 输出用户信息
Write-Host "Current User Information:"
Write-Host "Username: $($userInfo.UserName)"
Write-Host "User Domain: $($userInfo.UserDomain)"
Write-Host "Computer Name: $($userInfo.ComputerName)"
Write-Host "Home Directory: $($userInfo.HomeDirectory)"
Write-Host "Current Directory: $($userInfo.CurrentDirectory)"
Write-Host "Current Time: $($userInfo.DateTime)"

# 返回用户信息对象
$userInfo
