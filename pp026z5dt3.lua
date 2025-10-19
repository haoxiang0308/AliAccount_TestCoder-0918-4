-- 学生成绩数据
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 96},
    {name = "钱七", score = 88},
}

local average = 87.80

-- 输出结果
print("学生成绩:")
for i, student in ipairs(studentGrades) do
    print("姓名: " .. student.name .. ", 成绩: " .. student.score)
end

print("\n平均分: " .. average)

return {students = studentGrades, average = average}
