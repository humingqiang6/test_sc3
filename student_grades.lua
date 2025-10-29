-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate average
local average = calculateAverage(studentGrades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Create a new table with grades and average to save
local dataToSave = {
    students = studentGrades,
    average = average
}

-- Generate random filename
local randomName = "student_data_" .. math.random(10000, 99999) .. ".lua"

-- Write the data to the random named file
local file = io.open(randomName, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("return {\n")
    
    file:write("  students = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("  },\n")
    
    file:write("  average = " .. string.format("%.2f", average) .. "\n")
    file:write("}\n")
    
    file:close()
    print("\nData saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end