// Testbench for D-Flip-Flop
module testbench_d_flipflop;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D-Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test different input values
        #10 d = 1;     // Set D to 1
        #10 d = 0;     // Set D to 0
        #10 d = 1;     // Set D to 1
        #10 d = 0;     // Set D to 0
        
        // Test reset
        #10 reset = 1; // Reset the flip-flop
        #10 reset = 0; // Release reset
        #10 d = 1;     // Set D to 1 after reset
        
        // Test with different D values
        #10 d = 0;
        #10 d = 1;
        #10 d = 0;
        
        // End simulation
        #20 $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
                 $time, reset, d, q, q_bar);
    end

    // Dump file for waveform viewing
    initial begin
        $dumpfile("testbench_7fPqP7ZlzZdX.vcd");
        $dumpvars(0, testbench_d_flipflop);
    end

endmodule