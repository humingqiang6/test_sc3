-- Function to calculate average of grades
function calculate_average(grades)
    local sum = 0
    local count = 0
    
    for i, grade in ipairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Create a table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
    ["Frank"] = 91,
    ["Grace"] = 83,
    ["Henry"] = 89
}

-- Calculate average grade
local total = 0
local num_students = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    num_students = num_students + 1
end

local average_grade = total / num_students

-- Print the results
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Create a new table with grades and average for saving
local result_table = {
    grades = student_grades,
    average = average_grade,
    total_students = num_students
}

-- Return the result table
return result_table