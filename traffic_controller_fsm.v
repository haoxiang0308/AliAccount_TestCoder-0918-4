// Traffic Light Controller using Finite State Machine
// Controls traffic lights for main road and side road
// States: Main Green, Main Yellow, Main Red, Side Green, Side Yellow, Side Red

module traffic_controller_fsm (
    input clk,
    input reset,
    output reg [2:0] main_light,    // 3-bit: Red, Yellow, Green
    output reg [2:0] side_light     // 3-bit: Red, Yellow, Green
);

    // Light state encodings
    parameter RED    = 3'b100;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b001;
    
    // FSM states
    parameter MAIN_GREEN  = 4'b0000;
    parameter MAIN_YELLOW = 4'b0001;
    parameter MAIN_RED    = 4'b0010;
    parameter SIDE_GREEN  = 4'b0011;
    parameter SIDE_YELLOW = 4'b0100;
    parameter SIDE_RED    = 4'b0101;
    
    reg [3:0] current_state, next_state;
    
    // Timer for controlling light duration
    reg [21:0] timer;  // Large counter for simulation purposes
    parameter MAIN_GREEN_TIME = 22'd20000000;  // Time for main green
    parameter YELLOW_TIME     = 22'd5000000;   // Time for yellow
    parameter SIDE_GREEN_TIME = 22'd15000000;  // Time for side green
    parameter RED_TIME        = 22'd2000000;   // Time for red
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= MAIN_GREEN;
            timer <= 22'b0;
        end
        else begin
            if (timer < 22'h3FFFFFF) begin
                timer <= timer + 1;
            end
            else begin
                timer <= 22'b0;
                current_state <= next_state;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            MAIN_GREEN:  next_state = (timer >= MAIN_GREEN_TIME) ? MAIN_YELLOW : MAIN_GREEN;
            MAIN_YELLOW: next_state = (timer >= YELLOW_TIME) ? MAIN_RED : MAIN_YELLOW;
            MAIN_RED:    next_state = (timer >= RED_TIME) ? SIDE_GREEN : MAIN_RED;
            SIDE_GREEN:  next_state = (timer >= SIDE_GREEN_TIME) ? SIDE_YELLOW : SIDE_GREEN;
            SIDE_YELLOW: next_state = (timer >= YELLOW_TIME) ? SIDE_RED : SIDE_YELLOW;
            SIDE_RED:    next_state = (timer >= RED_TIME) ? MAIN_GREEN : SIDE_RED;
            default:     next_state = MAIN_GREEN;
        endcase
    end
    
    // Output logic - set lights based on current state
    always @(*) begin
        case (current_state)
            MAIN_GREEN:  begin
                main_light = GREEN;
                side_light = RED;
            end
            MAIN_YELLOW: begin
                main_light = YELLOW;
                side_light = RED;
            end
            MAIN_RED: begin
                main_light = RED;
                side_light = GREEN;
            end
            SIDE_GREEN: begin
                main_light = RED;
                side_light = GREEN;
            end
            SIDE_YELLOW: begin
                main_light = RED;
                side_light = YELLOW;
            end
            SIDE_RED: begin
                main_light = GREEN;
                side_light = RED;
            end
            default: begin
                main_light = RED;
                side_light = RED;
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_controller_fsm;
    reg clk, reset;
    wire [2:0] main_light, side_light;
    
    traffic_controller_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test sequence
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run for some time to see state transitions
        #500000000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: %b | Main: %b (%s) | Side: %b (%s)", 
                 $time, uut.current_state,
                 main_light, 
                 (main_light == 3'b100) ? "RED" : 
                 (main_light == 3'b010) ? "YELLOW" : "GREEN",
                 side_light,
                 (side_light == 3'b100) ? "RED" : 
                 (side_light == 3'b010) ? "YELLOW" : "GREEN");
    end
    
endmodule