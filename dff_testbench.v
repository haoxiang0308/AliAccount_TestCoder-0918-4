// Testbench for D-FlipFlop
`timescale 1ns/1ps

module dff_testbench;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D-FlipFlop module (assuming it's named d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle every 5ns to get 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #20;
    
    // Deassert reset
    reset = 0;
    
    // Apply test vectors
    #10 d = 1;    // Set D to 1
    #20 d = 0;    // Set D to 0
    #20 d = 1;    // Set D to 1
    #20 d = 0;    // Set D to 0
    #20 d = 1;    // Set D to 1
    
    // Test reset functionality
    #10 reset = 1;  // Assert reset
    #20 reset = 0;  // Deassert reset
    #10 d = 0;      // Set D to 0
    
    // More test cases
    #20 d = 1;
    #20 d = 0;
    
    // End simulation
    #50 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
  // Dump file for waveform viewing
  initial begin
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
  end

endmodule