-- Function to generate a random string for filename
function random_string(length)
    local result = {}
    for i = 1, length do
        -- Generate random character (a-z, A-Z, 0-9)
        local char_type = math.random(3)
        if char_type == 1 then
            -- Lowercase letter
            table.insert(result, string.char(math.random(97, 122)))
        elseif char_type == 2 then
            -- Uppercase letter
            table.insert(result, string.char(math.random(65, 90)))
        else
            -- Digit
            table.insert(result, string.char(math.random(48, 57)))
        end
    end
    return table.concat(result)
end

-- Lua table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculate_average(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate the average
local average_grade = calculate_average(student_grades)

-- Generate a random filename
math.randomseed(os.time())  -- Initialize random seed
local random_filename = "student_data_" .. random_string(8) .. ".lua"

-- Open file for writing
local file = io.open(random_filename, "w")

if file then
    -- Write the Lua table and average to the file
    file:write("-- Student grades data\n")
    file:write("local student_grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    file:write("}\n\n")
    
    file:write("-- Calculated average\n")
    file:write(string.format("local average_grade = %.2f\n\n", average_grade))
    
    file:write("-- Print the results\n")
    file:write("print(\"Student Grades:\")\n")
    file:write("for name, grade in pairs(student_grades) do\n")
    file:write("    print(name .. \": \" .. grade)\n")
    file:write("end\n\n")
    
    file:write("print(\"\\nAverage Grade: \" .. average_grade)\n\n")
    
    file:write("-- Return the data\n")
    file:write("return {\n")
    file:write("    grades = student_grades,\n")
    file:write("    average = average_grade\n")
    file:write("}\n")
    
    file:close()
    print("Student grades data saved to: " .. random_filename)
    print("\nStudent Grades:")
    for name, grade in pairs(student_grades) do
        print(name .. ": " .. grade)
    end
    print("\nAverage Grade: " .. string.format("%.2f", average_grade))
else
    print("Error: Could not create file " .. random_filename)
end