// 交通灯控制器 Verilog 状态机
// 控制一个十字路口的交通灯：东西方向和南北方向

`timescale 1ns / 1ps

module traffic_light_controller (
    input wire clk,          // 时钟信号
    input wire reset,        // 复位信号
    output reg [2:0] NS_light,  // 南北方向灯 (bit 2: 红, bit 1: 黄, bit 0: 绿)
    output reg [2:0] EW_light   // 东西方向灯 (bit 2: 红, bit 1: 黄, bit 0: 绿)
);

    // 定义状态
    typedef enum reg [2:0] {
        NS_GREEN = 3'b000,    // 南北方向绿灯
        NS_YELLOW = 3'b001,   // 南北方向黄灯
        EW_RED_WAIT = 3'b010, // 东西方向红灯等待
        EW_GREEN = 3'b011,    // 东西方向绿灯
        EW_YELLOW = 3'b100,   // 东西方向黄灯
        NS_RED_WAIT = 3'b101  // 南北方向红灯等待
    } state_t;

    state_t current_state, next_state;

    // 计数器，用于控制灯的持续时间
    reg [23:0] counter;  // 计数器，假设时钟周期为1秒，最大计数约1600万秒
    parameter NS_GREEN_TIME = 20;    // 南北方向绿灯时间 (秒)
    parameter NS_YELLOW_TIME = 5;    // 南北方向黄灯时间 (秒)
    parameter EW_GREEN_TIME = 20;    // 东西方向绿灯时间 (秒)
    parameter EW_YELLOW_TIME = 5;    // 东西方向黄灯时间 (秒)

    // 状态寄存器
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 0;  // 状态切换时重置计数器
            end else begin
                counter <= counter + 1;  // 计数器递增
            end
        end
    end

    // 组合逻辑，确定下一个状态
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME)
                    next_state = EW_RED_WAIT;
                else
                    next_state = NS_YELLOW;
            end
            EW_RED_WAIT: begin
                // 短暂等待，确保方向切换安全
                if (counter >= 2)
                    next_state = EW_GREEN;
                else
                    next_state = EW_RED_WAIT;
            end
            EW_GREEN: begin
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME)
                    next_state = NS_RED_WAIT;
                else
                    next_state = EW_YELLOW;
            end
            NS_RED_WAIT: begin
                // 短暂等待，确保方向切换安全
                if (counter >= 2)
                    next_state = NS_GREEN;
                else
                    next_state = NS_RED_WAIT;
            end
            default: next_state = NS_GREEN;
        endcase
    end

    // 输出逻辑，设置交通灯状态
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                NS_light = 3'b001;  // 南北方向绿灯亮
                EW_light = 3'b100;  // 东西方向红灯亮
            end
            NS_YELLOW: begin
                NS_light = 3'b010;  // 南北方向黄灯亮
                EW_light = 3'b100;  // 东西方向红灯亮
            end
            EW_RED_WAIT: begin
                NS_light = 3'b100;  // 南北方向红灯亮
                EW_light = 3'b100;  // 东西方向红灯亮
            end
            EW_GREEN: begin
                NS_light = 3'b100;  // 南北方向红灯亮
                EW_light = 3'b001;  // 东西方向绿灯亮
            end
            EW_YELLOW: begin
                NS_light = 3'b100;  // 南北方向红灯亮
                EW_light = 3'b010;  // 东西方向黄灯亮
            end
            NS_RED_WAIT: begin
                NS_light = 3'b100;  // 南北方向红灯亮
                EW_light = 3'b100;  // 东西方向红灯亮
            end
            default: begin
                NS_light = 3'b100;  // 默认南北方向红灯亮
                EW_light = 3'b100;  // 默认东西方向红灯亮
            end
        endcase
    end

endmodule

// 测试模块
module tb_traffic_light_controller;
    reg clk, reset;
    wire [2:0] NS_light, EW_light;

    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );

    // 生成时钟
    initial begin
        clk = 0;
        forever #500000 clk = ~clk;  // 500ms周期的时钟，表示1秒时间单位
    end

    // 初始化和复位
    initial begin
        reset = 1;
        #100000;  // 等待100ms
        reset = 0;
    end

    // 运行测试
    initial begin
        #10000000;  // 运行10秒
        $display("NS_light: %b, EW_light: %b", NS_light, EW_light);
        #10000000;  // 再运行10秒
        $display("NS_light: %b, EW_light: %b", NS_light, EW_light);
        #10000000;  // 再运行10秒
        $display("NS_light: %b, EW_light: %b", NS_light, EW_light);
        #10000000;  // 再运行10秒
        $display("NS_light: %b, EW_light: %b", NS_light, EW_light);
        #10000000;  // 再运行10秒
        $display("NS_light: %b, EW_light: %b", NS_light, EW_light);
        $finish;
    end

endmodule