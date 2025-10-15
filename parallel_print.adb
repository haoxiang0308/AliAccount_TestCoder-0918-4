with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;
with Ada.Calendar;
with Ada.Task_Identification;

procedure Parallel_Print is
   package TIO renames Ada.Text_IO;
   package ITIO renames Ada.Integer_Text_IO;
   package FTIO renames Ada.Float_Text_IO;
   package FRO renames Ada.Numerics.Float_Random;
   
   task type Printer_Task;
   task body Printer_Task is
      Gen : FRO.Generator;
      Rand_Num : Float;
   begin
      FRO.Reset(Gen);
      Rand_Num := FRO.Random(Gen);
      
      for I in 1..5 loop
         TIO.Put_Line("Task " & Ada.Task_Identification.Image(Ada.Task_Identification.Current_Task) & " - Message " & Integer'Image(I) & " - Rand: " & Float'Image(Rand_Num));
         delay 0.1;
      end loop;
   end Printer_Task;
   
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;
begin
   TIO.Put_Line("Starting parallel tasks...");
   delay 1.0;
   TIO.Put_Line("All tasks completed.");
end Parallel_Print;