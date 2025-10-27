-- Ada程序演示任务并行处理和消息打印
with Ada.Text_IO; use Ada.Text_IO;

procedure Concurrent_Print is
   -- 定义一个任务类型来并行打印消息
   task type Message_Task (Task_Number : Natural) is
      entry Start;
   end Message_Task;

   -- 任务的具体实现
   task body Message_Task is
   begin
      select
         accept Start;
         
         for I in 1 .. 3 loop
            Put_Line("Message_Task" & Natural'Image(Task_Number) & 
                    " printing message " & I'Image);
            
            -- 简短延迟，使输出更清晰
            delay 0.1;
         end loop;
      or
         delay 5.0; -- 超时以防任务无法启动
      end select;
   end Message_Task;

   -- 创建三个任务实例
   Task1 : Message_Task(1);
   Task2 : Message_Task(2);
   Task3 : Message_Task(3);

begin
   Put_Line("Starting concurrent printing tasks...");
   
   -- 启动所有任务
   Task1.Start;
   Task2.Start;
   Task3.Start;
   
   Put_Line("All tasks have been started.");
   
   -- 等待任务完成（这里使用延迟来确保任务完成）
   delay 2.0;
   
   Put_Line("Program completed.");
end Concurrent_Print;