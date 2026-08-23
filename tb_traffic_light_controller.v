module tb_traffic_light_controller;

    reg clk;
    reg reset;

    wire red;
    wire yellow;
    wire green;

    // Instantiate the Traffic Light Controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Generate clock
    always #5 clk = ~clk;

    // Test procedure
    initial begin

        // Initialize signals
        clk = 0;
        reset = 1;

        // Apply reset
        #10;
        reset = 0;

        // Run simulation
        #50;

        $finish;
    end

    // Display output
    initial begin
        $monitor("Time = %0t | Reset = %b | Red = %b | Yellow = %b | Green = %b",
                  $time, reset, red, yellow, green);
    end

endmodule
