# 获取当前用户信息
Write-Host "当前用户信息："
$currentUser = $env:USERNAME
$fullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$currentUser'").FullName
$domain = $env:USERDOMAIN
$userSid = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$currentUser'").SID
$homeDir = $env:USERPROFILE
$computerName = $env:COMPUTERNAME

Write-Host "用户名: $currentUser"
Write-Host "全名: $fullName"
Write-Host "域: $domain"
Write-Host "SID: $userSid"
Write-Host "主目录: $homeDir"
Write-Host "计算机名: $computerName"

# 获取更详细的用户信息
$currentUserDetails = Get-LocalUser -Name $currentUser
Write-Host "启用状态: $($currentUserDetails.Enabled)"
Write-Host "最后登录时间: $($currentUserDetails.LastLogon)"
Write-Host "描述: $($currentUserDetails.Description)"
