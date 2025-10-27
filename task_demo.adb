with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;

procedure Task_Demo is
   task type Print_Task (Id : Integer);
   
   task body Print_Task is
   begin
      for Counter in 1..5 loop
         Ada.Text_IO.Put("Task ");
         Ada.Integer_Text_IO.Put(Item => Id, Width => 1);
         Put_Line(" - Message " & Counter'Img);
         
         -- 简单延迟（如果没有定时功能，这将只是循环）
         delay 0.2;
      end loop;
   end Print_Task;
   
   -- 创建多个任务实例
   Task_A : Print_Task(1);
   Task_B : Print_Task(2);
   Task_C : Print_Task(3);

begin
   Put_Line("Main program waiting for tasks to complete...");
   
   -- 等待所有任务完成
   null;
   
   Put_Line("All tasks completed.");
end Task_Demo;