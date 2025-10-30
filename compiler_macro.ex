defmodule CompilerInfo do
  defmacro print_and_save_compile_info do
    # 获取当前时间戳作为部分文件名
    timestamp = System.system_time(:second)
    # 生成随机数作为文件名的一部分
    random_num = :rand.uniform(1000000)
    filename = "/workspace/compile_info_#{timestamp}_#{random_num}.ex"

    # 编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      node: Node.self(),
      elixir_version: System.version(),
      compile_time: DateTime.utc_now()
    }

    # 打印信息到控制台
    IO.puts("=== 编译时信息 ===")
    IO.inspect(compile_info)

    # 将信息保存到随机命名的.ex文件中
    File.write!(filename, 
      "## 编译时信息\n" <>
      "## 文件: #{inspect(compile_info.file)}\n" <>
      "## 模块: #{inspect(compile_info.module)}\n" <> 
      "## 函数: #{inspect(compile_info.function)}\n" <>
      "## 行号: #{inspect(compile_info.line)}\n" <>
      "## 节点: #{inspect(compile_info.node)}\n" <>
      "## Elixir版本: #{inspect(compile_info.elixir_version)}\n" <>
      "## 编译时间: #{inspect(compile_info.compile_time)}\n\n" <>
      "# 编译时信息数据\n#{inspect(compile_info)}"
    )

    IO.puts("编译时信息已保存到: #{filename}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir表达式
    quote do
      unquote(Macro.to_string(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfo

  def test_function do
    CompilerInfo.print_and_save_compile_info()
    IO.puts("这是测试函数")
  end
end