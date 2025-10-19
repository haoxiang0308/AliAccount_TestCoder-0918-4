import random
import string
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 96},
    {"name": "钱七", "score": 88}
]

# 计算平均分
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    total = sum(student["score"] for student in grades)
    return total / len(grades)

average = calculate_average(student_grades)

# 生成随机文件名
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.lua"

random_filename = generate_random_filename()

# 创建Lua文件内容
lua_content = f"""-- 学生成绩数据
local studentGrades = {{
"""

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += f"""}}

local average = {average:.2f}

-- 输出结果
print("学生成绩:")
for i, student in ipairs(studentGrades) do
    print("姓名: " .. student.name .. ", 成绩: " .. student.score)
end

print("\\n平均分: " .. average)

return {{students = studentGrades, average = average}}
"""

# 写入随机命名的文件
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"学生成绩数据已保存到文件: {random_filename}")