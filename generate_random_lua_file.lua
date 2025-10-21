-- 生成随机命名的Lua文件并写入学生成绩数据

-- 学生成绩表
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分函数
function calculateAverage(grades)
    local total = 0
    for i, student in ipairs(grades) do
        total = total + student.score
    end
    return total / #grades
end

-- 生成随机文件名
local randomName = "student_data_" .. tostring(os.time()):sub(6) .. math.random(1000, 9999) .. ".lua"

-- 计算平均分
local average = calculateAverage(studentGrades)

-- 创建并写入随机命名的文件
local file = io.open(randomName, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write(string.format("    {name = \"%s\", score = %d},\n", student.name, student.score))
    end
    file:write("}\n\n")
    file:write(string.format("local average = %.2f\n", average))
    file:write("print(\"学生成绩列表:\")\n")
    file:write("for i, student in ipairs(studentGrades) do\n")
    file:write("    print(\"姓名: \" .. student.name .. \", 成绩: \" .. student.score)\n")
    file:write("end\n")
    file:write("print(\"\\n平均分: \" .. average)\n")
    file:write("\nreturn {grades = studentGrades, average = average}\n")
    file:close()
    
    print("已创建文件: " .. randomName)
    print("文件包含学生成绩和平均分计算")
else
    print("无法创建文件: " .. randomName)
end