import macros, random, times, strutils

# 定义一个宏，用于生成重复的API函数
macro generateApiFunctions(count: static[int], prefix: static[string]): untyped =
  result = newStmtList()
  
  for i in 1..count:
    let procName = ident(prefix & $i)
    let apiProc = quote do:
      proc `procName`(id: int): string =
        result = "API call to " & `procName`.name & " with id: " & $id
        echo result
        return result
    result.add(apiProc)

# 生成随机文件名的辅助过程
proc generateRandomFileName(prefix = "api_generated_"): string =
  let timestamp = int(epochTime() * 1000) mod 1000000
  let randomPart = rand(999999)
  return prefix & $timestamp & "_" & $randomPart & ".nim"

# 生成完整的API代码文件
proc generateApiCodeFile() =
  var codeContent = "# Generated API module by Nim macro system\n"
  codeContent.add("import std/[strutils, sequtils, httpclient, json]\n\n")
  
  # 定义API模型
  codeContent.add("type\n")
  codeContent.add("  ApiUser* = object\n")
  codeContent.add("    id*: int\n")
  codeContent.add("    name*: string\n")
  codeContent.add("    email*: string\n\n")
  
  # 生成多个API端点
  for i in 1..8:
    codeContent.add("proc apiEndpoint" & $i & "*(reqData: string): string =\n")
    codeContent.add("  result = \"Response from endpoint " & $i & ": \" & reqData\n")
    codeContent.add("  echo result\n\n")
  
  # 生成批量处理函数
  codeContent.add("proc processAllEndpoints*(data: seq[string]): seq[string] =\n")
  for i in 1..8:
    codeContent.add("  result.add(apiEndpoint" & $i & "(data[" & $(i-1 mod 3) & "]))\n")
  codeContent.add("\n")
  
  # 主模块
  codeContent.add("when isMainModule:\n")
  codeContent.add("  let testData = @[\n")
  for i in 1..3:
    codeContent.add("    \"test_data_" & $i & "\",\n")
  codeContent.add("  ]\n")
  codeContent.add("  let results = processAllEndpoints(testData)\n")
  codeContent.add("  echo \"Processed \", results.len, \" endpoints\"\n")
  
  # 生成随机文件名并保存
  let fileName = generateRandomFileName()
  writeFile(fileName, codeContent)
  echo "Generated API code file: ", fileName

# 使用宏生成API函数
generateApiFunctions(6, "apiCall")

# 示例使用
when isMainModule:
  echo "Using generated API functions..."
  
  # 使用生成的API函数
  for i in 1..3:
    let funcName = "apiCall" & $i
    echo "Calling: ", funcName
    # 调用相应的生成函数
    case i
    of 1: discard apiCall1(100+i)
    of 2: discard apiCall2(100+i)
    of 3: discard apiCall3(100+i)
    else: echo "Skipping function"
  
  # 实际调用前几个生成的函数
  discard apiCall1(101)
  discard apiCall2(102)
  discard apiCall3(103)
  
  # 生成API代码文件
  echo "\nGenerating complete API module..."
  generateApiCodeFile()
  
  echo "\nProfessional Nim macro demonstration completed!"