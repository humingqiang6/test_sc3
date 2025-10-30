# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `compiler_macro.ex` - 包含CompilerInfo模块和print_and_save_compile_info宏的实现
- `usage_example.exs` - 使用示例脚本

## 宏功能

`CompilerInfo.print_and_save_compile_info()` 宏会：

1. 收集编译时信息（文件名、模块名、函数名、行号、节点、Elixir版本、编译时间）
2. 将信息打印到控制台
3. 将信息保存到随机命名的.ex文件中（格式：`compile_info_{timestamp}_{random_number}.ex`）

## 使用方法

1. 首先确保系统已安装Elixir
2. 运行代码：
   ```bash
   elixir compiler_macro.ex
   ```

## 代码说明

宏使用了Elixir的元编程功能，在编译时获取上下文信息。它使用`__CALLER__`来获取当前调用上下文，并使用`System.system_time/1`和`:rand.uniform/1`生成随机文件名。

文件保存在与源文件相同的目录中，文件名包含时间戳和随机数以确保唯一性。