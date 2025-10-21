import random
import time

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
def calculate_average(grades):
    total = sum(student["score"] for student in grades)
    return total / len(grades)

average = calculate_average(student_grades)

# 生成随机文件名
random_number = random.randint(1000, 9999)
timestamp = str(int(time.time()))[-5:]  # 取时间戳的后5位
random_filename = f"student_data_{timestamp}{random_number}.lua"

# 创建Lua文件内容
lua_content = f"""-- 学生成绩数据
local studentGrades = {{
"""

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += f"""}}

local average = {average:.2f}

print("学生成绩列表:")
for i, student in ipairs(studentGrades) do
    print("姓名: " .. student.name .. ", 成绩: " .. student.score)
end

print("\\n平均分: " .. average)

return {{grades = studentGrades, average = average}}
"""

# 写入随机命名的文件
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"已创建文件: {random_filename}")
print("文件包含学生成绩和平均分计算")