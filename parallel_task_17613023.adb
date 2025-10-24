with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;

procedure Parallel_Task_17613023 is
   -- 定义任务类型
   task type Worker_Task;
   
   -- 全局变量
   Counter : Integer := 0;
   Task_List : array (1..5) of Worker_Task;

   -- 任务定义
   task body Worker_Task is
      Local_Counter : Integer;
      Value : Float;
      Seed : Ada.Numerics.Float_Random.Generator;
   begin
      -- 初始化随机数生成器
      Ada.Numerics.Float_Random.Reset(Seed);
      
      -- 获取局部计数器值
      Local_Counter := Counter;
      
      -- 生成随机数作为任务标识
      Value := Ada.Numerics.Float_Random.Random(Seed);
      
      -- 任务执行过程
      for I in 1..3 loop
         -- 打印消息
         Put_Line("Task " & Integer'Image(Local_Counter) & " - Message " & Integer'Image(I) & 
                  " with random value: " & Float'Image(Value));
         
         -- 短暂延迟，模拟工作
         delay 0.1;
      end loop;
      
      -- 更新共享计数器
      Counter := Counter + 1;
      
   exception
      when others =>
         Put_Line("Error in task execution");
   end Worker_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成
   for T of Task_List loop
      null; -- 任务自动启动，这里只是等待它们完成
   end loop;
   
   Put_Line("All tasks completed. Final counter value: " & Integer'Image(Counter));
   
end Parallel_Task_17613023;