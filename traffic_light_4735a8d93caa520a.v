// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - RED (for main road)
// - GREEN (for main road) 
// - YELLOW (for main road)
// - RED_GREEN (for side road)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] main_light,    // Main road light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] side_light     // Side road light: [2]Red, [1]Yellow, [0]Green
);

    // Define states
    parameter RED_STATE = 3'b000;
    parameter GREEN_STATE = 3'b001;
    parameter YELLOW_STATE = 3'b010;
    parameter RED_GREEN_STATE = 3'b011;

    // Internal state register
    reg [2:0] current_state, next_state;

    // Timer for state duration
    reg [19:0] timer; // 20-bit timer for longer delays
    parameter T_RED = 20'd5000000;      // Red time (5 seconds at 10MHz)
    parameter T_GREEN = 20'd3000000;    // Green time (3 seconds at 10MHz)
    parameter T_YELLOW = 20'd1000000;   // Yellow time (1 second at 10MHz)
    parameter T_RED_GREEN = 20'd2000000; // Red/Green time (2 seconds at 10MHz)

    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED_STATE;
        else
            current_state <= next_state;
    end

    // Timer - increments when not at max, resets when state changes
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 20'b0;
        else if (current_state != next_state || timer == T_YELLOW) // Reset timer on state change or when reaching max
            timer <= 20'b0;
        else if (timer < T_YELLOW || 
                 (current_state == RED_STATE && timer < T_RED) || 
                 (current_state == GREEN_STATE && timer < T_GREEN) || 
                 (current_state == RED_GREEN_STATE && timer < T_RED_GREEN))
            timer <= timer + 1'b1;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: 
                if (timer >= T_RED)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
                    
            GREEN_STATE:
                if (timer >= T_GREEN)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
                    
            YELLOW_STATE:
                if (timer >= T_YELLOW)
                    next_state = RED_GREEN_STATE;
                else
                    next_state = YELLOW_STATE;
                    
            RED_GREEN_STATE:
                if (timer >= T_RED_GREEN)
                    next_state = RED_STATE;
                else
                    next_state = RED_GREEN_STATE;
                    
            default: next_state = RED_STATE;
        endcase
    end

    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                main_light = 3'b100;  // Main road: Red
                side_light = 3'b001;  // Side road: Green
            end
            
            GREEN_STATE: begin
                main_light = 3'b001;  // Main road: Green
                side_light = 3'b100;  // Side road: Red
            end
            
            YELLOW_STATE: begin
                main_light = 3'b010;  // Main road: Yellow
                side_light = 3'b100;  // Side road: Red
            end
            
            RED_GREEN_STATE: begin
                main_light = 3'b100;  // Main road: Red
                side_light = 3'b010;  // Side road: Yellow
            end
            
            default: begin
                main_light = 3'b100;  // Default to Red for safety
                side_light = 3'b100;  // Default to Red for safety
            end
        endcase
    end

endmodule

// Testbench module
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] side_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period = 100MHz
    end
    
    // Initialize and run simulation
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run for 20 seconds of simulation
        #200000000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t ns, State=%b, Main Light=[R:%b,Y:%b,G:%b], Side Light=[R:%b,Y:%b,G:%b]", 
                 $time, uut.current_state, 
                 main_light[2], main_light[1], main_light[0],
                 side_light[2], side_light[1], side_light[0]);
    end

endmodule