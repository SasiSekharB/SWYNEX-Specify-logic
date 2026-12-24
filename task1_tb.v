
module digital_controller_tb;

    reg reset, enable, in_a, in_b, clk;
    wire exp_out;

    digital_controller uut (
        .reset(reset),
        .enable(enable),
        .in_a(in_a),
        .in_b(in_b),
        .clk(clk),
        .exp_out(exp_out)
    );

    initial begin
        reset = 1;
        enable = 0;
        clk = 0;
        in_a = 0;
        in_b = 0;
    end

    always #5 clk = ~clk;
    always #2 in_b = ~in_b;
    always #4 in_a = ~in_a;
    always #8 enable = ~enable;
    always #16 reset = ~reset;

    initial #1000 $finish;

endmodule