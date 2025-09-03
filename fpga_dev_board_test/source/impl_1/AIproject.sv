module led_blinker_2hz (
    output logic led
);

    logic clk;

    // Instantiate the OSC block
    osc_0 osc_inst (
        .clkout(clk)
        // Add enable or other ports if necessary
    );

    // Blink at 2 Hz (assuming 48 MHz oscillator)
    localparam int unsigned MAX_COUNT = 24_000_000 - 1;
    logic [24:0] counter = 0;

    always_ff @(posedge clk) begin
        if (counter == MAX_COUNT) begin
            counter <= 0;
            led <= ~led;
        end else begin
            counter <= counter + 1;
        end
    end

endmodule
