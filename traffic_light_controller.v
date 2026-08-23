module traffic_light_controller (
    input clk,
    input reset,
    output reg red,
    output reg yellow,
    output reg green
);

    // State declaration
    reg [1:0] state;

    // Define states
    parameter RED    = 2'b00,
              GREEN  = 2'b01,
              YELLOW = 2'b10;

    // State transition
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= RED;
        else begin
            case (state)
                RED:    state <= GREEN;
                GREEN:  state <= YELLOW;
                YELLOW: state <= RED;
                default: state <= RED;
            endcase
        end
    end

    // Output logic
    always @(*) begin
        case (state)
            RED: begin
                red = 1'b1;
                yellow = 1'b0;
                green = 1'b0;
            end

            GREEN: begin
                red = 1'b0;
                yellow = 1'b0;
                green = 1'b1;
            end

            YELLOW: begin
                red = 1'b0;
                yellow = 1'b1;
                green = 1'b0;
            end

            default: begin
                red = 1'b1;
                yellow = 1'b0;
                green = 1'b0;
            end
        endcase
    end

endmodule
