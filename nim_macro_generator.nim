import macros, random, times, strutils

# 定义一个宏来生成重复代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  result = newStmtList()
  for i in 0..<count:
    let repeatedCode = code.copy()
    result.add(repeatedCode)

# 生成随机文件名的辅助过程
proc generateRandomFileName(): string =
  let timestamp = int(epochTime() * 1000) mod 1000000
  let randomPart = rand(999999)
  return "generated_code_" & $timestamp & "_" & $randomPart & ".nim"

# 生成重复代码并保存到随机命名的文件
proc generateAndSaveCode(count: int) =
  # 创建一个包含重复代码的字符串
  var codeContent = "import std/[strutils, sequtils]\n\n"
  codeContent.add("# Generated repeated code " & $count & " times\n\n")
  
  for i in 1..count:
    codeContent.add("# Code block " & $i & "\n")
    codeContent.add("proc exampleProc" & $i & "(): string =\n")
    codeContent.add("  result = \"This is generated code block number: " & $i & "\"\n")
    codeContent.add("  echo result\n\n")
  
  # 生成随机文件名
  let fileName = generateRandomFileName()
  
  # 保存到文件
  writeFile(fileName, codeContent)
  echo "Generated code saved to: ", fileName

# 示例：生成5次重复代码
when isMainModule:
  # 使用宏生成重复代码
  echo "Using macro to generate repeated code..."
  generateRepeatedCode(3):
    echo "This is a repeated statement"
  
  # 生成并保存到随机命名的文件
  echo "Generating code and saving to random file..."
  generateAndSaveCode(5)