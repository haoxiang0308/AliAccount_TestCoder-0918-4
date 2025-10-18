with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Task_Identification;
with Ada.Numerics.Discrete_Random;

procedure parallel_tasks_12345 is
   package TIO renames Ada.Text_IO;
   
   -- 定义任务类型
   task type Worker_Task is
      entry Start(ID : in Integer);
   end Worker_Task;
   
   -- 实现任务类型
   task body Worker_Task is
      My_ID : Integer;
      subtype Random_Range is Integer range 1..5;
      package Random_Generator is new Ada.Numerics.Discrete_Random(Random_Range);
      Gen : Random_Generator.Generator;
      Delay_Time : Random_Range;
   begin
      accept Start(ID : in Integer) do
         My_ID := ID;
      end Start;
      
      Random_Generator.Reset(Gen);
      
      for I in 1..3 loop
         Delay_Time := Random_Generator.Random(Gen);
         TIO.Put_Line("Task " & Integer'Image(My_ID) & " - Message" & Integer'Image(I) & " (delayed " & Integer'Image(Delay_Time) & " seconds)");
         delay Duration(Delay_Time);
      end loop;
      
      TIO.Put_Line("Task " & Integer'Image(My_ID) & " completed.");
   end Worker_Task;
   
   -- 创建任务实例
   Task1 : Worker_Task;
   Task2 : Worker_Task;
   Task3 : Worker_Task;

begin
   TIO.Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   
   TIO.Put_Line("All tasks started. Waiting for completion...");
   
   -- 等待任务完成
   null; -- 任务会在完成自身工作后自动结束
   
   TIO.Put_Line("Main procedure completed.");
end parallel_tasks_12345;