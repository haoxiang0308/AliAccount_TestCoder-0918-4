// Testbench for D-flipflop
`timescale 1ns/1ps

module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Output
    wire q;
    
    // Instantiate the D-flipflop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end
    
    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test data input
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;
        
        // Test reset functionality
        #10 reset = 1;
        #10 reset = 0;
        #10 d = 1;
        
        // End simulation
        #20 $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t ns, clk=%b, reset=%b, d=%b, q=%b", $time, clk, reset, d, q);
    end

endmodule