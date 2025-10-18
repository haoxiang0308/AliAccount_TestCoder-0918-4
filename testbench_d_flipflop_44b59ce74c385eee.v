// Testbench for D Flip-Flop
`timescale 1ns/1ps

module testbench_d_flipflop;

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
        forever #5 clk = ~clk;  // Toggle clk every 5 time units to get 10ns period
    end

    // Test sequence
    initial begin
        // Initialize
        $display("Time\t\tclk\treset\td\tq\tq_bar");
        $monitor("%0t\t\t%b\t%b\t%b\t%b\t%b", $time, clk, reset, d, q, q_bar);
        
        // Initialize inputs
        reset = 1;
        d = 0;
        #10;
        
        // Release reset and test
        reset = 0;
        #10;
        
        // Test different input values
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        // Test reset functionality
        reset = 1;
        #10;
        
        reset = 0;
        d = 1;
        #20;
        
        // Finish simulation
        #20;
        $finish;
    end

endmodule