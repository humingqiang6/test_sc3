# PowerShell脚本：获取当前用户信息
# 获取当前用户信息
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain, CsTotalPhysicalMemory
Write-Output "系统信息："
Write-Output $currentUserInfo

# 也可以使用其他方式获取用户信息
Write-Output "`n当前登录用户："
whoami

Write-Output "`n用户环境变量："
$env:USERNAME
$env:USERDOMAIN
$env:USERPROFILE

# 获取当前用户详细信息
Write-Output "`n当前用户详细信息："
$userDetails = Get-WmiObject -Class Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME -and $_.Domain -eq $env:USERDOMAIN}
if ($userDetails) {
    Write-Output $userDetails
}