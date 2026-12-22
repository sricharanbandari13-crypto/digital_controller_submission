// Digital controller - simulated practice project
// Combinational, active-high reset. All inputs/outputs are one-bit logic.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    // Reset has priority; output is asserted only when enabled and both inputs are 1.
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
