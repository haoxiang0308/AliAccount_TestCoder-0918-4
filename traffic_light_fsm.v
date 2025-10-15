// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with red, yellow, and green lights
// The timing can be adjusted by changing the COUNT_MAX parameter

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal (active high)
    output reg [2:0] lights   // Output: [2] Red, [1] Yellow, [0] Green
);

    // Timing parameters (in clock cycles)
    parameter COUNT_MAX = 25'd30000000;  // Adjust for simulation vs real hardware
    parameter RED_TIME = COUNT_MAX;
    parameter GREEN_TIME = COUNT_MAX;
    parameter YELLOW_TIME = COUNT_MAX/6;  // Shorter yellow light time

    // State definitions
    typedef enum reg [2:0] {
        RED_STATE = 3'b001,
        GREEN_STATE = 3'b010,
        YELLOW_STATE = 3'b100
    } state_t;

    state_t current_state, next_state;
    reg [24:0] counter;
    reg [24:0] counter_max;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 0;
        end else begin
            if (counter < counter_max - 1) begin
                counter <= counter + 1;
            end else begin
                current_state <= next_state;
                counter <= 0;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                next_state = GREEN_STATE;
                counter_max = RED_TIME;
            end
            GREEN_STATE: begin
                next_state = YELLOW_STATE;
                counter_max = GREEN_TIME;
            end
            YELLOW_STATE: begin
                next_state = RED_STATE;
                counter_max = YELLOW_TIME;
            end
            default: begin
                next_state = RED_STATE;
                counter_max = RED_TIME;
            end
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            RED_STATE: lights = 3'b100;      // Red on
            GREEN_STATE: lights = 3'b001;    // Green on
            YELLOW_STATE: lights = 3'b010;   // Yellow on
            default: lights = 3'b100;        // Default to red
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #500;
        
        $display("Simulation completed");
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | Lights: %b (R=%b, Y=%b, G=%b)", 
                 $time, reset, lights, lights[2], lights[1], lights[0]);
    end

endmodule