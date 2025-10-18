// Traffic Light Controller using Finite State Machine
// Controls traffic lights for main road and side road
// Randomly named file as requested

module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] main_light,    // 3-bit: Red, Yellow, Green for main road
    output reg [2:0] side_light     // 3-bit: Red, Yellow, Green for side road
);

// Light state definitions
parameter RED = 3'b100;
parameter YELLOW = 3'b010;
parameter GREEN = 3'b001;

// State definitions
parameter MAIN_GREEN = 3'b000,
          MAIN_YELLOW = 3'b001,
          SIDE_GREEN = 3'b010,
          SIDE_YELLOW = 3'b011;

reg [2:0] current_state, next_state;

// Counter for timing control
reg [19:0] counter;
parameter MAIN_GREEN_TIME = 20'd5000000,  // 5 seconds at 10MHz clock
          YELLOW_TIME = 20'd2000000;      // 2 seconds

// State transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= MAIN_GREEN;
        counter <= 20'b0;
    end
    else begin
        case (current_state)
            MAIN_GREEN: begin
                if (counter < MAIN_GREEN_TIME - 1) 
                    counter <= counter + 1;
                else begin
                    counter <= 20'b0;
                    current_state <= MAIN_YELLOW;
                end
            end
            MAIN_YELLOW: begin
                if (counter < YELLOW_TIME - 1) 
                    counter <= counter + 1;
                else begin
                    counter <= 20'b0;
                    current_state <= SIDE_GREEN;
                end
            end
            SIDE_GREEN: begin
                if (counter < MAIN_GREEN_TIME - 1) 
                    counter <= counter + 1;
                else begin
                    counter <= 20'b0;
                    current_state <= SIDE_YELLOW;
                end
            end
            SIDE_YELLOW: begin
                if (counter < YELLOW_TIME - 1) 
                    counter <= counter + 1;
                else begin
                    counter <= 20'b0;
                    current_state <= MAIN_GREEN;
                end
            end
            default: current_state <= MAIN_GREEN;
        endcase
    end
end

// Output logic
always @(*) begin
    case (current_state)
        MAIN_GREEN: begin
            main_light = GREEN;
            side_light = RED;
        end
        MAIN_YELLOW: begin
            main_light = YELLOW;
            side_light = RED;
        end
        SIDE_GREEN: begin
            main_light = RED;
            side_light = GREEN;
        end
        SIDE_YELLOW: begin
            main_light = RED;
            side_light = YELLOW;
        end
        default: begin
            main_light = RED;
            side_light = RED;
        end
    endcase
end

endmodule

// Testbench for traffic light controller
module tb_traffic_light;
    reg clk, reset;
    wire [2:0] main_light, side_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10MHz clock (10ns period)
    end
    
    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, tb_traffic_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for 25 seconds worth of time
        #250000000;
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Main: %b | Side: %b | State: %s", 
                 $time, main_light, side_light, 
                 (uut.current_state == uut.MAIN_GREEN) ? "MAIN_GREEN" :
                 (uut.current_state == uut.MAIN_YELLOW) ? "MAIN_YELLOW" :
                 (uut.current_state == uut.SIDE_GREEN) ? "SIDE_GREEN" :
                 (uut.current_state == uut.SIDE_YELLOW) ? "SIDE_YELLOW" : "UNKNOWN");
    end
endmodule