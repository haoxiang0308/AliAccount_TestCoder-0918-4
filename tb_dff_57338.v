// Тестовая плата для D-триггера
module dff_testbench;
  
  // Объявление сигналов
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_not;
  
  // Инстанс D-триггера (предполагаем, что модуль называется d_flip_flop)
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_not(q_not)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Тактовый сигнал с периодом 10
  end
  
  // Тестирование
  initial begin
    // Инициализация сигналов
    reset = 1;
    d = 0;
    
    // Сброс
    #10;
    reset = 0;
    
    // Тестовые векторы
    #10 d = 1;
    #10 d = 0;
    #10 d = 1;
    #10 d = 0;
    
    // Дополнительные тесты с разными значениями сброса
    #10 reset = 1;
    #10 reset = 0; d = 1;
    #10 d = 0;
    
    // Завершение симуляции
    #20 $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_NOT: %b", 
             $time, clk, reset, d, q, q_not);
  end

endmodule