import os
import random
import string

def generate_powershell_script():
    # PowerShell脚本内容 - 获取当前用户信息
    powershell_content = '''# 获取当前用户信息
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
'''

    # 生成随机文件名
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filename = f"user_info_{random_chars}.ps1"
    
    # 写入PowerShell文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(powershell_content)
    
    print(f"PowerShell脚本已保存到: {filename}")
    return filename

if __name__ == "__main__":
    generate_powershell_script()