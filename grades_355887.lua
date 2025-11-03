-- 学生成绩表和平均分计算
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0
for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

print("学生成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("
平均分: " .. string.format("%.2f", average))

return {grades = student_grades, average = average}
