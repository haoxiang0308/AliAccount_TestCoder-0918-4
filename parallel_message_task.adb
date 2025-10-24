with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Message_Task is
   -- 定义任务类型
   task type Message_Task (Task_Id : Integer);
   
   -- 实现任务类型
   task body Message_Task is
      subtype Message_Range is Integer range 1..5;
      package Rand is new Ada.Numerics.Discrete_Random(Message_Range);
      Gen : Rand.Generator;
   begin
      Rand.Reset(Gen);
      for I in 1..3 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(Task_Id) & " - Message " & Integer'Image(I));
         -- 随机延迟以展示并行性
         delay Duration(Rand.Random(Gen) * 0.1);
      end loop;
   end Message_Task;
   
   -- 创建任务实例
   Task1 : Message_Task(1);
   Task2 : Message_Task(2);
   Task3 : Message_Task(3);

begin
   Ada.Text_IO.Put_Line("Main program waiting for tasks to complete...");
   -- 等待所有任务完成
   null; -- 任务会在完成时自动终止
end Parallel_Message_Task;