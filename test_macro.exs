# 导入宏定义
Code.require_file("compile_info_macro.ex")

# 使用宏
defmodule TestModule do
  import CompileInfoMacro

  def test_function do
    print_compile_info("测试编译时信息")
  end

  def another_test do
    print_compile_info("另一个测试信息")
  end
end

# 调用函数以触发宏
TestModule.test_function()
TestModule.another_test()