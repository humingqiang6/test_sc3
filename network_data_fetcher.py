import requests
import random
import string
import os

def fetch_and_save_network_data(url):
    """
    获取网络数据并保存到随机命名的.dart文件中
    """
    try:
        # 发起网络请求
        response = requests.get(url)
        
        # 检查响应状态
        if response.status_code != 200:
            raise Exception(f'请求失败，状态码: {response.status_code}')
        
        # 获取响应数据
        response_body = response.text
        
        # 生成随机文件名
        random_file_name = generate_random_file_name()
        
        # 将数据写入随机命名的.dart文件
        file_path = os.path.join('/workspace', random_file_name)
        with open(file_path, 'w', encoding='utf-8') as file:
            file.write(response_body)
        
        print(f'网络数据已成功保存到: {random_file_name}')
        
        return random_file_name
    except Exception as e:
        print(f'获取网络数据时发生错误: {e}')
        raise

def generate_random_file_name():
    """
    生成随机文件名的辅助函数
    """
    chars = string.ascii_letters + string.digits
    # 生成10-20个字符的随机字符串
    length = random.randint(10, 20)  # 10到20之间的随机长度
    random_string = ''.join(random.choice(chars) for _ in range(length))
    
    return f'{random_string}.dart'

# 示例使用
if __name__ == "__main__":
    try:
        # 示例：获取一个公共API的数据并保存
        file_name = fetch_and_save_network_data('https://httpbin.org/json')
        print(f'数据已保存到文件: {file_name}')
    except Exception as e:
        print(f'主函数执行出错: {e}')