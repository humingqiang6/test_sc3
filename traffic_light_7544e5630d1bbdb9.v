// Traffic Light Controller using Finite State Machine
// Designed with Verilog

module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] NS_light,  // North-South traffic light (R=3'b100, Y=3'b010, G=3'b001)
    output reg [2:0] EW_light   // East-West traffic light (R=3'b100, Y=3'b010, G=3'b001)
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN    = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW   = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN    = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW   = 3'b011,  // North-South Red, East-West Yellow
        ALL_RED     = 3'b100   // All Red (safety state)
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    parameter NS_GREEN_TIME = 24'd5000000;  // Time for NS green (5 seconds at 10MHz clock)
    parameter NS_YELLOW_TIME = 24'd2000000; // Time for NS yellow (2 seconds at 10MHz clock)
    parameter EW_GREEN_TIME = 24'd5000000;  // Time for EW green (5 seconds at 10MHz clock)
    parameter EW_YELLOW_TIME = 24'd2000000; // Time for EW yellow (2 seconds at 10MHz clock)
    parameter ALL_RED_TIME = 24'd500000;    // Time for all red (0.5 seconds at 10MHz clock)

    // State register - synchronous reset
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'b0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 24'b0;  // Reset counter when changing states
            end else begin
                counter <= counter + 1;  // Increment counter
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            EW_GREEN: begin
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            ALL_RED: begin
                if (counter >= ALL_RED_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = ALL_RED;
            end
            default: next_state = NS_GREEN;  // Default to NS_GREEN
        endcase
    end

    // Output logic - determine light states based on current state
    always_comb begin
        case (current_state)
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
            ALL_RED: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b100;  // Red
            end
            default: begin
                NS_light = 3'b100;  // Default to Red
                EW_light = 3'b100;  // Default to Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;

    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period = 100MHz, but we'll slow it down for testing
    end

    // Test sequence
    initial begin
        $display("Time, NS_light, EW_light");
        $monitor("%0t, NS: %b, EW: %b", $time, NS_light, EW_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for 25 seconds worth of time at 10MHz clock
        #250000000;
        
        $finish;
    end

endmodule