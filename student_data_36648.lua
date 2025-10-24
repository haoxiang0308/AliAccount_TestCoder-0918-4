-- Lua table to store student grades
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculate_average(grades)
    local sum = 0
    local count = 0
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    if count == 0 then
        return 0
    end
    return sum / count
end

-- Calculate the average grade
local average_grade = calculate_average(student_grades)

-- Print the student grades and average
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Return the data for potential use in other scripts
return {
    students = student_grades,
    average = average_grade
}