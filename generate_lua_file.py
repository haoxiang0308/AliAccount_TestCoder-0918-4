import random
import string

# 生成随机文件名
def generate_random_filename():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.lua"

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "孙七", "score": 95}
]

# 计算平均分
total_score = sum(student["score"] for student in student_grades)
student_count = len(student_grades)
average_score = total_score / student_count

# 生成Lua文件内容
lua_content = f"""-- Lua表存储学生成绩
local student_grades = {{
{', '.join([f'    {{name = "{student["name"]}", score = {student["score"]}}}' for student in student_grades])}
}}

-- 计算平均分
local total_score = 0
local student_count = #{'{' + ', '.join([f'{{name = "{student["name"]}", score = {student["score"]}}}' for student in student_grades]) + '}'}
student_count = {student_count}

for i, student in ipairs(student_grades) do
    total_score = total_score + student.score
end

local average_score = total_score / student_count

-- 输出结果
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print("姓名: " .. student.name .. ", 成绩: " .. student.score)
end

print("\\n总分: " .. total_score)
print("学生人数: " .. student_count)
print("平均分: " .. string.format("%.2f", average_score))
"""

# 生成随机文件名并写入文件
random_filename = generate_random_filename()
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"已创建文件: {random_filename}")
print("文件内容:")
print(lua_content)