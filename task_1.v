module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire in_a,
    input  wire in_b,
    output reg  exp_out
);

always @(posedge clk) begin
    if (reset)
        exp_out <= 1'b0;
    else if (!enable)
        exp_out <= 1'b0;
    else
        exp_out <= in_a & in_b;
end

endmodule
