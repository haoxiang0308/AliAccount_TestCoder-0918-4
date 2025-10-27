// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;
    
    // Instantiate the D flip-flop module
    // Assuming the DFF module has inputs: clk, reset, d and outputs: q, q_bar
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end
    
    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test different input combinations
        #10;
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        reset = 1;  // Reset again
        #10;
        reset = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        
        // End simulation
        #20;
        $display("Test completed");
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t ns, CLK=%b, RESET=%b, D=%b, Q=%b, Q_BAR=%b", 
                 $time, clk, reset, d, q, q_bar);
    end
    
    // Write output to file
    initial begin
        $dumpfile("dff_testbench.vcd");
        $dumpvars(0, dff_testbench);
    end
endmodule