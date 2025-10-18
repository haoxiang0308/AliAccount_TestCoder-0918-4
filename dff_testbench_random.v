`timescale 1ns / 1ps

module dff_testbench;
    reg clk, reset, d;
    wire q;

    // Instantiate the D flip-flop module (assuming it's named dff)
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        d = 0;
        #10;
        reset = 0; // Release reset
        
        // Test different input values
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        
        // Test with reset
        reset = 1;
        #10;
        reset = 0;
        
        // Continue with more tests
        d = 1;
        #20;
        d = 0;
        #20;
        
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end
endmodule