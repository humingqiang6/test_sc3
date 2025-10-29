// Traffic Light Controller using Finite State Machine
// States: Red (both directions), Green_NS (North-South), Yellow_NS (North-South), Green_EW (East-West), Yellow_EW (East-West)

module traffic_light_controller (
    input clk,          // Clock signal
    input reset,        // Reset signal
    output reg [2:0] ns_light,  // North-South light (Red=3'b100, Yellow=3'b010, Green=3'b001)
    output reg [2:0] ew_light   // East-West light (Red=3'b100, Yellow=3'b010, Green=3'b001)
);

    // State encoding
    parameter RED_ALL = 3'b000,
              GREEN_NS = 3'b001,
              YELLOW_NS = 3'b010,
              GREEN_EW = 3'b011,
              YELLOW_EW = 3'b100;

    reg [2:0] current_state, next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED_ALL;
        else
            current_state <= next_state;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            RED_ALL:        next_state = GREEN_NS;
            GREEN_NS:       next_state = YELLOW_NS;
            YELLOW_NS:      next_state = GREEN_EW;
            GREEN_EW:       next_state = YELLOW_EW;
            YELLOW_EW:      next_state = GREEN_NS;  // Return to GREEN_NS, but could also cycle back to RED_ALL if needed
            default:        next_state = RED_ALL;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            RED_ALL: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b100;  // EW Red
            end
            GREEN_NS: begin
                ns_light = 3'b001;  // NS Green
                ew_light = 3'b100;  // EW Red
            end
            YELLOW_NS: begin
                ns_light = 3'b010;  // NS Yellow
                ew_light = 3'b100;  // EW Red
            end
            GREEN_EW: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b001;  // EW Green
            end
            YELLOW_EW: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b010;  // EW Yellow
            end
            default: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b100;  // EW Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light");
        $monitor("%0t, %b, %b", $time, ns_light, ew_light);

        reset = 1;
        #10;
        reset = 0;

        // Run simulation for several cycles
        #200;

        $finish;
    end

endmodule