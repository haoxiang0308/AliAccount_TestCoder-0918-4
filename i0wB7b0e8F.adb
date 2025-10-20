with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   -- 定义一个任务类型
   task type Worker_Task is
      entry Start(ID : in Integer);
   end Worker_Task;

   -- 任务的具体实现
   task body Worker_Task is
      Task_ID : Integer;
   begin
      accept Start(ID : in Integer) do
         Task_ID := ID;
      end Start;
      
      -- 模拟一些工作
      for I in 1..3 loop
         Put_Line("Task " & Integer'Image(Task_ID) & " - Message" & Integer'Image(I));
         delay 0.1; -- 稍微延迟以观察并行效果
      end loop;
   end Worker_Task;

   -- 创建任务实例
   Task1 : Worker_Task;
   Task2 : Worker_Task;
   Task3 : Worker_Task;
   
   -- 用于生成随机文件名的包
   package Rand is new Ada.Numerics.Discrete_Random(Integer);
   Gen : Rand.Generator;
   
   -- 生成随机数作为文件名的一部分
   Random_Num : Integer;
   
begin
   Rand.Reset(Gen);
   Random_Num := Rand.Random(Gen);
   
   Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   
   Put_Line("All tasks completed.");
   
   -- 输出随机数（用于验证随机命名）
   Put_Line("Random number used for naming: " & Integer'Image(Random_Num));
end Parallel_Tasks;