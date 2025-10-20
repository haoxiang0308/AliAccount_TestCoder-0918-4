// Testbench for D Flip-Flop
`timescale 1ns / 1ps

module dff_testbench;
  
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  // Note: This assumes a module named 'dff' with inputs d, clk, reset
  // and outputs q, q_bar. If the actual module has different ports,
  // adjust the instantiation accordingly.
  dff uut (
    .d(d),
    .clk(clk),
    .reset(reset),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5ns (10ns period)
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    d = 0;
    reset = 1;
    
    // Wait for a bit to establish initial conditions
    #10;
    
    // Release reset
    reset = 0;
    #10;
    
    // Test various input combinations
    // Test 1: d = 1
    d = 1;
    #20;  // Wait for 2 clock cycles
    
    // Test 2: d = 0
    d = 0;
    #20;  // Wait for 2 clock cycles
    
    // Test 3: d = 1 again
    d = 1;
    #20;  // Wait for 2 clock cycles
    
    // Test 4: reset while d = 0
    d = 0;
    reset = 1;
    #15;
    
    // Release reset with d = 1
    reset = 0;
    #20;  // Wait for 2 clock cycles
    
    // Final test with d = 0
    d = 0;
    #20;  // Wait for 2 clock cycles
    
    // End simulation
    $display("Simulation completed");
    $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time: %0t | D: %b | CLK: %b | RESET: %b | Q: %b | Q_BAR: %b", 
             $time, d, clk, reset, q, q_bar);
  end

endmodule

// Example D Flip-Flop implementation for testing
// (This would normally be in a separate file)
module dff(d, clk, reset, q, q_bar);
  input d, clk, reset;
  output reg q;
  output q_bar;
  
  assign q_bar = ~q;
  
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end
endmodule