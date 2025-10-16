// Simple D Flip-Flop module
module dff(clk, reset, d, q, q_bar);
  input clk;
  input reset;
  input d;
  output reg q;
  output wire q_bar;
  
  // Invert q to get q_bar
  assign q_bar = ~q;
  
  // D Flip-Flop logic
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset output to 0
    else
      q <= d;  // Store input data
  end
endmodule