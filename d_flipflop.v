// Модуль D-триггера
`timescale 1ns/1ps

module d_flipflop(
    input clk,
    input rst,
    input d,
    output reg q,
    output wire q_bar
);

// Инверсия выхода Q
assign q_bar = ~q;

// Основная логика D-триггера
always @(posedge clk or posedge rst) begin
    if (rst)
        q <= 0;  // Сброс в 0 при активном сигнале сброса
    else
        q <= d;  // Сохранение значения D на выходе Q
end

endmodule