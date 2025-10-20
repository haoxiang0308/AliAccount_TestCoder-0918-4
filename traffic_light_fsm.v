// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with RED, YELLOW, GREEN lights
// States: RED -> GREEN -> YELLOW -> RED (cycling)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal (active high)
    output reg [2:0] lights   // 3-bit output: [2] = RED, [1] = YELLOW, [0] = GREEN
);

    // Define states for the traffic light FSM
    parameter RED_STATE    = 3'b001;
    parameter GREEN_STATE  = 3'b010;
    parameter YELLOW_STATE = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    parameter RED_TIME    = 24'd5000000;   // Time for RED light (adjust as needed)
    parameter GREEN_TIME  = 24'd3000000;   // Time for GREEN light (adjust as needed)
    parameter YELLOW_TIME = 24'd1000000;   // Time for YELLOW light (adjust as needed)
    
    // State register - updates current state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED_STATE;
        else
            current_state <= next_state;
    end
    
    // Counter - resets when state changes
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 24'd0;
        else if (current_state != next_state)  // Reset counter when state changes
            counter <= 24'd0;
        else
            counter <= counter + 1;
    end
    
    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (counter >= RED_TIME)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            
            GREEN_STATE: begin
                if (counter >= GREEN_TIME)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            
            YELLOW_STATE: begin
                if (counter >= YELLOW_TIME)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            
            default: next_state = RED_STATE;
        endcase
    end
    
    // Output logic - sets the light outputs based on current state
    always @(*) begin
        case (current_state)
            RED_STATE:    lights = 3'b100;  // RED only
            GREEN_STATE:  lights = 3'b010;  // GREEN only
            YELLOW_STATE: lights = 3'b001;  // YELLOW only
            default:      lights = 3'b100;  // Default to RED
        endcase
    end
    
endmodule

// Testbench for traffic light controller
module traffic_light_tb;
    reg clk, reset;
    wire [2:0] lights;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test sequence
    initial begin
        $display("Time, RED, YELLOW, GREEN");
        $monitor("%0t, %b, %b, %b", $time, lights[2], lights[1], lights[0]);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #100000;
        
        $finish;
    end
endmodule