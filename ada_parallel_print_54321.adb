with Ada.Text_IO; use Ada.Text_IO;

procedure ada_parallel_print_54321 is

   task type Printer_Task (ID : Integer);

   task body Printer_Task is
   begin
      for I in 1..3 loop
         Put_Line("Task" & Integer'Image(ID) & " - Message" & Integer'Image(I));
         delay 0.2;  -- 短暂延迟以观察并行性
      end loop;
   end Printer_Task;

   -- 创建多个任务实例，每个任务有唯一的ID
   Task1 : Printer_Task (1);
   Task2 : Printer_Task (2);
   Task3 : Printer_Task (3);

begin
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   delay 2.0;
   
   Put_Line("All tasks completed.");
end ada_parallel_print_54321;