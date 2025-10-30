// Тестовая плата для D-триггера
`timescale 1ns/1ps

module dff_testbench;
    reg clk;
    reg rst;
    reg d;
    wire q, q_bar;

    // Инстанс D-триггера (предполагаем, что модуль называется d_flipflop)
    d_flipflop uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый сигнал с периодом 10 нс
    end

    // Тестовые векторы
    initial begin
        // Инициализация сигналов
        rst = 1;
        d = 0;
        
        // Сброс
        #15;
        rst = 0;
        
        // Тестирование различных входных комбинаций
        #10 d = 1;      // Установка D в 1
        #10 d = 0;      // Установка D в 0
        #10 d = 1;      // Установка D в 1
        #10 d = 0;      // Установка D в 0
        #10 d = 1;      // Установка D в 1
        
        // Проверка сброса
        #5 rst = 1;     // Сброс
        #10 rst = 0;
        #10 d = 1;      // После сброса проверяем работу
        
        // Завершение симуляции
        #20 $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | CLK: %b RST: %b D: %b Q: %b Q_BAR: %b", 
                 $time, clk, rst, d, q, q_bar);
    end

endmodule