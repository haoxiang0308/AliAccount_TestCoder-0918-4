// Traffic Light Controller using Finite State Machine
// Controls traffic lights for a simple intersection
module traffic_light_controller (
    input clk,           // Clock signal
    input reset,         // Reset signal
    output reg [2:0] NS_light,  // North-South lights: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] EW_light   // East-West lights: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states for the traffic light controller
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,    // North-South Green, East-West Red
              NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,    // North-South Red, East-West Green
              EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

    reg [2:0] current_state, next_state;

    // Timer for controlling light duration
    reg [21:0] timer;  // 22-bit timer for longer delays
    parameter NS_GREEN_TIME = 22'd25000000,  // 25 million clock cycles (e.g., 500 seconds at 50MHz)
              NS_YELLOW_TIME = 22'd5000000,  // 5 million clock cycles
              EW_GREEN_TIME = 22'd25000000,  // 25 million clock cycles
              EW_YELLOW_TIME = 22'd5000000;  // 5 million clock cycles

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            timer <= 22'b0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 22'b0;  // Reset timer when changing states
            end else begin
                timer <= timer + 1;  // Increment timer
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            
            NS_GREEN: 
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
                    
            default: next_state = IDLE;
        endcase
    end

    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b100;  // Red
            end
            
            NS_GREEN: begin
                NS_light = 3'b001;  // Green
                EW_light = 3'b100;  // Red
            end
            
            NS_YELLOW: begin
                NS_light = 3'b010;  // Yellow
                EW_light = 3'b100;  // Red
            end
            
            EW_GREEN: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b001;  // Green
            end
            
            EW_YELLOW: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b010;  // Yellow
            end
            
            default: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b100;  // Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk, reset;
    wire [2:0] NS_light, EW_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #500000000;
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS_light: %b | EW_light: %b | State: %s", 
                 $time, NS_light, EW_light, 
                 (uut.current_state == uut.IDLE) ? "IDLE" : 
                 (uut.current_state == uut.NS_GREEN) ? "NS_GREEN" : 
                 (uut.current_state == uut.NS_YELLOW) ? "NS_YELLOW" : 
                 (uut.current_state == uut.EW_GREEN) ? "EW_GREEN" : 
                 (uut.current_state == uut.EW_YELLOW) ? "EW_YELLOW" : "UNKNOWN");
    end
endmodule