// Traffic Light Controller using Finite State Machine
// States: Red, Red-Yellow, Green, Yellow
// Outputs: Red, Yellow, Green LEDs for main and side roads

module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] main_light,    // Red[2], Yellow[1], Green[0] for main road
    output reg [2:0] side_light     // Red[2], Yellow[1], Green[0] for side road
);

    // State encoding
    parameter RED = 3'b000,
              RED_YELLOW = 3'b001,
              GREEN = 3'b010,
              YELLOW = 3'b011;

    reg [2:0] current_state, next_state;

    // Timer for state transitions
    reg [23:0] timer;  // 24-bit timer for longer delays
    parameter T_RED = 24'd50000000,      // 5 seconds at 10MHz
              T_RED_YELLOW = 24'd10000000, // 1 second
              T_GREEN = 24'd50000000,     // 5 seconds
              T_YELLOW = 24'd20000000;    // 2 seconds

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED;
        else
            current_state <= next_state;
    end

    // Timer logic
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 24'b0;
        else if (current_state == next_state)  // Stay in same state
            timer <= timer + 1'b1;
        else  // State transition, reset timer
            timer <= 24'b0;
    end

    // Next state logic
    always @(*) begin
        case(current_state)
            RED: begin
                if (timer >= T_RED)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            
            RED_YELLOW: begin
                if (timer >= T_RED_YELLOW)
                    next_state = GREEN;
                else
                    next_state = RED_YELLOW;
            end
            
            GREEN: begin
                if (timer >= T_GREEN)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            
            YELLOW: begin
                if (timer >= T_YELLOW)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            
            default: next_state = RED;
        endcase
    end

    // Output logic - light control
    always @(*) begin
        case(current_state)
            RED: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b001;  // Side: Green
            end
            
            RED_YELLOW: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b010;  // Side: Yellow
            end
            
            GREEN: begin
                main_light = 3'b001;  // Main: Green
                side_light = 3'b100;  // Side: Red
            end
            
            YELLOW: begin
                main_light = 3'b010;  // Main: Yellow
                side_light = 3'b100;  // Side: Red
            end
            
            default: begin
                main_light = 3'b100;  // Default: Main Red
                side_light = 3'b100;  // Default: Side Red
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk, reset;
    wire [2:0] main_light, side_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period = 100MHz, but we'll slow down for simulation
    end
    
    // Reset sequence
    initial begin
        reset = 1;
        #20;
        reset = 0;
    end
    
    // Simulation stop
    initial begin
        #500000000;  // Run for a while to see state transitions
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: %b | Main: R%b Y%b G%b | Side: R%b Y%b G%b", 
                 $time, uut.current_state,
                 main_light[2], main_light[1], main_light[0],
                 side_light[2], side_light[1], side_light[0]);
    end

endmodule