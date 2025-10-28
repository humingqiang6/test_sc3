defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 获取当前时间戳作为随机部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      message: unquote(message),
      timestamp: DateTime.utc_now() |> DateTime.to_string()
    }

    # 将信息保存到文件
    File.write(filename, inspect(compile_info, pretty: true))

    quote do
      IO.puts("编译时信息已保存到文件: #{unquote(filename)}")
      IO.inspect(unquote(message))
      unquote(message)
    end
  end
end

# 使用示例
defmodule ExampleModule do
  import CompileInfoMacro

  def example_function do
    print_compile_info("这是编译时信息")
  end
end