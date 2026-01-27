module dff_tb;
    reg clk, reset, d;
    wire q, q_bar;
    
    // Тестируемый модуль D-триггера
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10 единиц времени на период
    end
    
    // Тестовый стимул
    initial begin
        // Инициализация
        reset = 1;
        d = 0;
        
        // Выход из сброса
        #20 reset = 0;
        
        // Тестирование установки в 0
        #10 d = 0;
        #10 d = 1;
        #10 d = 0;
        
        // Тестирование установки в 1
        #10 d = 1;
        #10 d = 0;
        #10 d = 1;
        
        // Повторный сброс
        #10 reset = 1;
        #10 d = 0;
        
        // Выход из сброса снова
        #10 reset = 0;
        #10 d = 1;
        
        // Завершение моделирования
        #20 $stop;
    end
    
    // Вывод результатов
    initial begin
        $monitor("Time=%0t: clk=%b, reset=%b, d=%b, q=%b, q_bar=%b", 
                 $time, clk, reset, d, q, q_bar);
    end
endmodule

// Модель D-триггера для тестирования
module dff (clk, reset, d, q, q_bar);
    input clk, reset, d;
    output reg q, q_bar;
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            q <= 0;
            q_bar <= 1;
        end else begin
            q <= d;
            q_bar <= ~d;
        end
    end
endmodule