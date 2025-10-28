# 引入宏定义
defmodule Example do
  require CompileTimeMacro

  # 使用宏来打印编译时信息并保存到随机文件
  CompileTimeMacro.print_and_save("Hello from compile time!")
  
  CompileTimeMacro.print_and_save("This is another compile-time message")
  
  def test do
    "Runtime function"
  end
end