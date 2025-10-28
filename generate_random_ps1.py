import random
import string
import os

# 生成随机的.ps1文件名
def generate_random_filename():
    # 使用随机字母和数字生成文件名
    letters_and_digits = string.ascii_letters + string.digits
    random_filename = ''.join(random.choice(letters_and_digits) for i in range(10))
    return f"{random_filename}.ps1"

# PowerShell脚本内容
ps1_content = '''# 获取当前用户信息的PowerShell脚本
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
'''

# 生成随机文件名
random_filename = generate_random_filename()
full_path = os.path.join('/workspace', random_filename)

# 将PowerShell脚本内容写入随机命名的文件
with open(full_path, 'w') as file:
    file.write(ps1_content)

print(f"PowerShell脚本已保存到: {full_path}")