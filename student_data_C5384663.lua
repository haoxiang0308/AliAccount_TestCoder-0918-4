-- Student grades data
local student_grades = {
    ["Alice"] = 85,
    ["Charlie"] = 78,
    ["Eve"] = 88,
    ["Diana"] = 96,
    ["Bob"] = 92,
}

-- Calculated average
local average_grade = 87.80

-- Print the results
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. average_grade)

-- Return the data
return {
    grades = student_grades,
    average = average_grade
}
