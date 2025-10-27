with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;
   
   -- 生成随机数生成器
   Gen : Generator;

   task type Worker_Task;
   type Worker_Task_Ptr is access Worker_Task;

   task body Worker_Task is
      Task_Id : Integer;
      Local_Gen : Generator := Gen; -- 为每个任务复制随机生成器
   begin
      -- 获取任务ID
      Task_Id := Integer(Worker_Task'Identity);
      
      for I in 1..3 loop
         -- 生成一个随机延迟来模拟不同的执行时间
         declare
            Delay_Time : Integer := Random(Local_Gen) mod 1000; -- 0-999毫秒
         begin
            delay Duration(Delay_Time) / 1000.0; -- 转换为秒
         end;
         
         Put_Line("Task " & Integer'Image(Task_Id) & " - Message " & Integer'Image(I));
      end loop;
   end Worker_Task;

   -- 创建多个任务
   Task1 : aliased Worker_Task;
   Task2 : aliased Worker_Task;
   Task3 : aliased Worker_Task;
   
begin
   Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成
   null; -- 实际上任务会在完成时自动终止
end Parallel_Tasks;