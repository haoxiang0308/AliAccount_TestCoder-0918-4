with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   package Random_Numbers is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Numbers;
   
   -- 任务类型定义
   task type Message_Task is
      entry Start(Msg : String; Count : Integer);
   end Message_Task;

   -- 任务实现
   task body Message_Task is
      Gen : Generator;
      Message : String(1..100);
      Msg_Len : Natural;
      Rand_Delay : Integer;
   begin
      Reset(Gen); -- 初始化随机数生成器
      accept Start(Msg : String; Count : Integer) do
         Msg_Len := Msg'Length;
         Message(1..Msg_Len) := Msg;
      end Start;
      
      for I in 1..Count loop
         Rand_Delay := Random(Gen) mod 1000; -- 随机延迟0-999毫秒
         
         Put_Line("Task " & Message'Address'Img & " - Message " & Integer'Image(I) & ": " & Message(1..Msg_Len));
         
         -- 简单的延迟循环 (模拟实际任务工作)
         for J in 1..Rand_Delay * 1000 loop
            null; -- 空操作
         end loop;
      end loop;
   end Message_Task;

   -- 创建几个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Put_Line("Starting parallel message tasks...");
   
   -- 启动任务
   Task1.Start("Hello from Task 1!", 3);
   Task2.Start("Greetings from Task 2!", 3);
   Task3.Start("Message from Task 3!", 3);
   
   Put_Line("All tasks started. Waiting for completion...");
   
   -- 等待所有任务完成
   delay 5.0; -- 等待5秒以确保所有任务完成
   
   Put_Line("Program completed.");
end Parallel_Messages;