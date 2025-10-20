-- 加载学生成绩脚本
local student_data = require("student_grades")

-- 生成随机文件名
local random_name = "grades_output_" .. math.random(10000, 99999) .. ".lua"

-- 将数据保存到随机命名的文件中
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩和平均分数据\n")
    file:write("local student_data = {\n")
    file:write("    students = {\n")
    for i, student in ipairs(student_data.students) do
        file:write(string.format("        {name = \"%s\", grade = %d},\n", student.name, student.grade))
    end
    file:write("    },\n")
    file:write(string.format("    average = %.2f\n", student_data.average))
    file:write("}\n\nreturn student_data\n")
    file:close()
    
    print("数据已保存到文件: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end