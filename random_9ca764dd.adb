with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   package Random_Numbers is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Numbers;
   
   -- 生成随机数生成器
   Gen : Generator;

   -- 定义任务类型
   task type Message_Task (Task_Id : Integer);

   -- 任务实现
   task body Message_Task is
      Local_Id : Integer := Task_Id;
      Delay_Time : Integer;
   begin
      -- 生成随机延迟时间
      Delay_Time := Random(Gen) mod 5 + 1;  -- 随机延迟1-5秒
      Put_Line("Task" & Integer'Image(Local_Id) & " starting with delay" & Integer'Image(Delay_Time));
      
      -- 等待随机时间
      delay Duration(Delay_Time);
      
      -- 打印消息
      Put_Line("Task" & Integer'Image(Local_Id) & " says: Hello from parallel task!");
      
      -- 再次等待并打印
      delay 1.0;
      Put_Line("Task" & Integer'Image(Local_Id) & " says: Finishing execution!");
   end Message_Task;

   -- 创建任务实例
   Task1 : Message_Task(1);
   Task2 : Message_Task(2);
   Task3 : Message_Task(3);
   Task4 : Message_Task(4);
   Task5 : Message_Task(5);

begin
   Put_Line("Main program started, tasks are running in parallel...");
   
   -- 等待所有任务完成
   null; -- 实际上，任务在完成之前程序不会结束
   
   Put_Line("Main program ending...");
end Parallel_Messages;