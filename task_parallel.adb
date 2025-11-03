with Ada.Text_IO;

procedure Task_Parallel is

   task Task1;
   task Task2;
   task Task3;

   task body Task1 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 1: Message " & Integer'Image(I));
         delay 0.5;
      end loop;
   end Task1;

   task body Task2 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 2: Message " & Integer'Image(I));
         delay 0.7;
      end loop;
   end Task2;

   task body Task3 is
   begin
      for I in 1..3 loop
         Ada.Text_IO.Put_Line("Task 3: Message " & Integer'Image(I));
         delay 1.0;
      end loop;
   end Task3;

begin
   Ada.Text_IO.Put_Line("Main program started");
   
   -- Wait for all tasks to complete by adding a delay
   delay 5.0;
   
   Ada.Text_IO.Put_Line("Main program finished");
end Task_Parallel;