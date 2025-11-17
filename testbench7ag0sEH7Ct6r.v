// Testbench for D Flip-Flop
`timescale 1ns/1ps

module testbench_d_flipflop();

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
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
        forever #5 clk = ~clk;  // Toggle clock every 5ns (10ns period)
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t ns - Reset applied: q = %b, q_bar = %b", $time, q, q_bar);
        
        // Release reset and test different inputs
        reset = 0;
        #10;
        $display("Time: %0t ns - After reset release: q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test input d = 1
        d = 1;
        #20;
        $display("Time: %0t ns - After setting d=1: q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test input d = 0
        d = 0;
        #20;
        $display("Time: %0t ns - After setting d=0: q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test toggling
        d = 1;
        #10;
        $display("Time: %0t ns - After setting d=1 again: q = %b, q_bar = %b", $time, q, q_bar);
        
        d = 0;
        #10;
        $display("Time: %0t ns - After setting d=0 again: q = %b, q_bar = %b", $time, q, q_bar);
        
        // Apply reset again
        reset = 1;
        #10;
        $display("Time: %0t ns - After reset applied again: q = %b, q_bar = %b", $time, q, q_bar);
        
        // End simulation
        #20;
        $finish;
    end

    // Monitor important signals
    initial begin
        $monitor("Time: %0t ns, clk: %b, reset: %b, d: %b, q: %b, q_bar: %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule