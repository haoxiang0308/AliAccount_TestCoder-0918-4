// D-триггер с асинхронным сбросом
module d_flip_flop(
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_not
);

  // Инвертированный выход
  assign q_not = ~q;

  // Процесс срабатывания по фронту
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule