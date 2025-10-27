import json
import uuid

# 定义坐标点类（模拟Scala样例类）
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def to_dict(self):
        return {"x": self.x, "y": self.y}

# 创建坐标点实例
point = Point(3.5, 7.2)
print(f"创建的坐标点: {point}")

# 生成随机文件名
random_filename = f"point_{str(uuid.uuid4())}.txt"

# 将坐标点信息保存到文件
with open(random_filename, 'w') as f:
    f.write(str(point))

print(f"坐标点已保存到文件: {random_filename}")
print(f"文件内容: {str(point)}")