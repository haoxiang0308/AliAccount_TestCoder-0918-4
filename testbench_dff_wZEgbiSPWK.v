// Testbench for D Flip-Flop
module dff_testbench();
  
  // Declare signals
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  // For this testbench, we'll assume a module called 'dff' with inputs clk, reset, d and outputs q, q_bar
  // If the actual module has different ports, adjust accordingly
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Generate clock signal
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units (10 time units period)
  end
  
  // Main test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #15;
    
    // Deassert reset
    reset = 0;
    
    // Test sequence
    #10 d = 1;      // Set D high
    #20 d = 0;      // Set D low
    #20 d = 1;      // Set D high again
    #20 d = 0;      // Set D low again
    
    // Test reset functionality
    #10 reset = 1;  // Assert reset
    #15 reset = 0;  // Deassert reset
    #10 d = 1;      // Set D high after reset
    
    // Finish simulation
    #20 $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", $time, reset, d, q, q_bar);
  end

endmodule