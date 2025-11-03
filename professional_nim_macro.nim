import macros, random, times, strutils, sequtils

# 定义一个宏，用于生成一系列相似的API端点处理函数
macro generateApiEndpoints(endpoints: static[seq[string]], modelType: typed): untyped =
  result = newStmtList()
  
  for i, endpoint in endpoints:
    let 
      endpointName = endpoint
      procNameGet = ident("get" & capitalizeAscii(endpointName))
      procNameCreate = ident("create" & capitalizeAscii(endpointName))
      procNameUpdate = ident("update" & capitalizeAscii(endpointName))
      procNameDelete = ident("delete" & capitalizeAscii(endpointName))
    
    # 生成获取单个资源的函数
    let getProc = quote do:
      proc `procNameGet`(id: int): `modelType` =
        echo("GET /" & `endpointName` & "/{id} endpoint called")
        result = `modelType`() # 返回默认值
    
    # 生成创建资源的函数
    let createProc = quote do:
      proc `procNameCreate`(data: `modelType`): `modelType` =
        echo("POST /" & `endpointName` & " endpoint called")
        result = data # 返回创建的数据
    
    # 生成更新资源的函数
    let updateProc = quote do:
      proc `procNameUpdate`(id: int, data: `modelType`): `modelType` =
        echo("PUT /" & `endpointName` & "/{id} endpoint called")
        result = data # 返回更新后的数据
    
    # 生成删除资源的函数
    let deleteProc = quote do:
      proc `procNameDelete`(id: int): bool =
        echo("DELETE /" & `endpointName` & "/{id} endpoint called")
        result = true # 返回删除成功
    
    result.add(getProc)
    result.add(createProc)
    result.add(updateProc)
    result.add(deleteProc)

# 定义一个宏，用于生成重复的验证函数
macro generateValidationFuncs(fields: static[seq[tuple[name: string, typ: string]]]): untyped =
  result = newStmtList()
  
  for field in fields:
    let 
      fieldName = field.name
      procName = ident("validate" & capitalizeAscii(fieldName))
      fieldTypeName = ident(field.typ)
    
    let validationProc = quote do:
      proc `procName`(value: `fieldTypeName`): bool =
        # 简单的验证逻辑，实际项目中会更复杂
        if value == default(`fieldTypeName`):
          echo("Validation failed for field: " & `fieldName`)
          return false
        echo("Validation passed for field: " & `fieldName`)
        return true
    
    result.add(validationProc)

# 生成随机文件名的辅助过程
proc generateRandomFileName(prefix = "api_generated_"): string =
  let timestamp = int(epochTime() * 1000) mod 1000000
  let randomPart = rand(999999)
  return prefix & $timestamp & "_" & $randomPart & ".nim"

# 生成完整的API代码文件
proc generateApiCodeFile() =
  var codeContent = "# Generated API module by Nim macro system\n"
  codeContent.add("import std/[strutils, sequtils, json, times]\n\n")
  
  # 定义一个简单的模型
  codeContent.add("type\n")
  codeContent.add("  UserModel* = object\n")
  codeContent.add("    id*: int\n")
  codeContent.add("    name*: string\n")
  codeContent.add("    email*: string\n")
  codeContent.add("    createdAt*: DateTime\n\n")
  
  # 生成API端点函数
  codeContent.add("# Generated API endpoints\n")
  for endpoint in ["user", "product", "order", "category"]:
    let capEndpoint = capitalizeAscii(endpoint)
    codeContent.add("# " & capEndpoint & " endpoints\n")
    for method in ["get", "create", "update", "delete"]:
      let procName = method & capEndpoint
      codeContent.add("proc " & procName & "*(id: int = 0, data: string = \"\"): string =\n")
      codeContent.add("  result = \"API call: " & method.toUpperCase & " /" & endpoint & "/\" & $(if id > 0: $id else: \"\") & " with data: \" & data\n")
      codeContent.add("  echo result\n\n")
  
  # 生成验证函数
  codeContent.add("# Generated validation functions\n")
  for field in ["name", "email", "description"]:
    codeContent.add("proc validate" & capitalizeAscii(field) & "*(value: string): bool =\n")
    codeContent.add("  if value.len < 1:\n")
    codeContent.add("    echo \"Validation failed for field: " & field & "\"\n")
    codeContent.add("    return false\n")
    codeContent.add("  echo \"Validation passed for field: " & field & "\"\n")
    codeContent.add("  return true\n\n")
  
  # 生成主测试函数
  codeContent.add("proc testGeneratedApi() =\n")
  codeContent.add("  echo \"Testing generated API endpoints...\"\n")
  for i in 1..3:
    codeContent.add("  discard get" & capitalizeAscii("user") & "(" & $i & ")\n")
  codeContent.add("  echo \"API tests completed\"\n\n")
  
  # 主模块
  codeContent.add("when isMainModule:\n")
  codeContent.add("  testGeneratedApi()\n")
  
  # 生成随机文件名并保存
  let fileName = generateRandomFileName()
  writeFile(fileName, codeContent)
  echo "Generated API code file: ", fileName

# 定义一个示例模型
type Person = object
  id: int
  name: string
  age: int

# 使用宏生成API端点
generateApiEndpoints(@["user", "person"], Person)

# 使用宏生成验证函数
generateValidationFuncs(@[
  (name: "name", typ: "string"),
  (name: "age", typ: "int"),
  (name: "email", typ: "string")
])

# 示例使用
when isMainModule:
  echo "Using generated API functions..."
  
  # 使用生成的API函数
  let person1 = getUser(123)
  echo "Retrieved person: ", person1.id, " ", person1.name, " ", person1.age
  
  let person2 = createPerson(Person(id: 456, name: "Alice", age: 30))
  echo "Created person: ", person2.id, " ", person2.name, " ", person2.age
  
  # 使用生成的验证函数
  echo "\nValidating fields..."
  discard validateName("John Doe")
  discard validateAge(25)
  discard validateEmail("john@example.com")
  
  # 生成API代码文件
  echo "\nGenerating complete API module..."
  generateApiCodeFile()
  
  echo "\nProfessional Nim macro demonstration completed!"