import random
import string
from dataclasses import dataclass
from pathlib import Path

# 模拟Scala样例类的行为
@dataclass
class Point:
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def copy(self, **kwargs):
        """模拟Scala样例类的copy方法"""
        new_kwargs = {'x': self.x, 'y': self.y}
        new_kwargs.update(kwargs)
        return Point(**new_kwargs)

def generate_random_filename(prefix="point_", suffix=".txt"):
    """生成随机文件名"""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"{prefix}{random_part}{suffix}"

def save_point_to_random_file(point):
    """将点保存到随机命名的文件中"""
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(str(point))
    return random_filename

# 创建一个示例点
point = Point(3.5, 4.2)
print(f"创建的坐标点: {point}")

# 保存到随机命名的文件
filename = save_point_to_random_file(point)
print(f"坐标点已保存到文件: {filename}")

# 验证文件内容
with open(filename, 'r') as f:
    content = f.read()
    print(f"文件内容: {content}")

# 演示类似样例类的复制功能
new_point = point.copy(x=5.0)
print(f"使用copy方法创建的新点: {new_point}")
print(f"原点: {point}")