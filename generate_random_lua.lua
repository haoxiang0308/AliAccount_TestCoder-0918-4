-- 生成随机命名的Lua文件并保存学生成绩数据

-- 引入之前创建的学生成绩数据
local studentData = require("student_grades")

-- 生成随机文件名的函数
function generateRandomName()
    local randomName = {}
    local chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    
    for i = 1, 10 do
        local index = math.random(1, #chars)
        randomName[i] = chars:sub(index, index)
    end
    
    return table.concat(randomName) .. ".lua"
end

-- 生成随机文件名
math.randomseed(os.time())  -- 初始化随机数种子
local randomFileName = generateRandomName()

-- 将学生成绩数据写入随机命名的文件
local file = io.open(randomFileName, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local studentGrades = {\n")
    
    for i, student in ipairs(studentData.students) do
        file:write(string.format("    {name = \"%s\", score = %d},\n", student.name, student.score))
    end
    
    file:write("}\n\n")
    file:write(string.format("local average = %.2f\n\n", studentData.average))
    file:write("-- 输出结果\n")
    file:write("print(\"学生成绩:\")\n")
    file:write("for i, student in ipairs(studentGrades) do\n")
    file:write("    print(\"姓名: \" .. student.name .. \", 成绩: \" .. student.score)\n")
    file:write("end\n\n")
    file:write("print(\"\\n平均分: \" .. average)\n\n")
    file:write("return {students = studentGrades, average = average}")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. randomFileName)
else
    print("无法创建文件: " .. randomFileName)
end