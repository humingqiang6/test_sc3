-- Function to generate a random string for filename
function random_string(length)
    local result = ""
    math.randomseed(os.time()) -- Initialize random seed
    for i = 1, length do
        local random_char = string.char(math.random(97, 122)) -- ASCII codes for 'a' to 'z'
        result = result .. random_char
    end
    return result
end

-- Function to calculate average of grades
function calculate_average(grades_table)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades_table) do
        total = total + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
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
local average_grade = calculate_average(student_grades)

-- Create a result table with grades and average
local result_table = {
    grades = student_grades,
    average = average_grade,
    total_students = 0
}

-- Count total students
for _ in pairs(student_grades) do
    result_table.total_students = result_table.total_students + 1
end

-- Generate random filename
local random_filename = random_string(10) .. ".lua"

-- Print the results to console
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))
print("Total Students: " .. result_table.total_students)
print("Saving data to file: " .. random_filename)

-- Write the table to the random-named file
local file = io.open(random_filename, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local student_data = {\n")
    
    file:write("  grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write("    [\"" .. name .. "\"] = " .. grade .. ",\n")
    end
    file:write("  },\n")
    
    file:write("  average = " .. string.format("%.2f", average_grade) .. ",\n")
    file:write("  total_students = " .. result_table.total_students .. "\n")
    file:write("}\n\n")
    file:write("return student_data\n")
    
    file:close()
    print("Data successfully saved to " .. random_filename)
else
    print("Error: Could not create file " .. random_filename)
end