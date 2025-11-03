import std/[macros, os]
import std/random

randomize()

# 定义一个宏，用于生成重复的代码块
macro generateRepeatedCode(count: static[int], codeBlock: untyped): untyped =
  ## 生成重复的代码块指定次数
  var resultStatements: seq[NimNode] = @[]
  
  # 重复添加代码块
  for i in 0..<count:
    let modifiedBlock = codeBlock.copyNimTree()
    resultStatements.add modifiedBlock
  
  result = newStmtList(resultStatements)

# 使用宏生成重复代码的示例
proc exampleUsage() =
  echo "开始生成重复代码"
  generateRepeatedCode(5):
    echo "这是重复的代码块"
  echo "重复代码生成完成"

# 函数：生成随机命名的.nim文件并保存宏生成的代码
proc generateRandomNimFile() =
  # 生成随机文件名
  let randomSuffix = rand(1000000).int
  let fileName = "generated_code_" & $randomSuffix & ".nim"
  
  # 准备要写入的代码内容，使用宏生成重复代码
  var codeContent = "import std/[strformat, times]\n\n"
  codeContent.add "# Generated file with repeated code using macro\n\n"
  codeContent.add "proc generatedRepeatedCode() =\n"
  
  # 这里模拟使用宏生成的重复代码
  for i in 1..10:
    codeContent.add "  echo($i echo " & $i & " & \" - Generated repeated line\"\n"
  
  codeContent.add "\n# Call the generated procedure\n"
  codeContent.add "generatedRepeatedCode()\n"
  
  # 将代码写入随机命名的文件
  writeFile(fileName, codeContent)
  echo "已生成文件: ", fileName

# 主程序
when isMainModule:
  exampleUsage()
  echo "\n生成随机命名的Nim文件..."
  generateRandomNimFile()