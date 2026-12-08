//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] sum;
    wire [5:0] next_count;
    wire [5:0] d_in;
    wire       c1, c2, c3, c4, c5;
    wire       terminal;

    // Increment state by 1
    full_adder FA0 (.A(state[0]), .B(1'b1), .Cin(1'b0), .Y(sum[0]), .Cout(c1));
    full_adder FA1 (.A(state[1]), .B(1'b0), .Cin(c1),   .Y(sum[1]), .Cout(c2));
    full_adder FA2 (.A(state[2]), .B(1'b0), .Cin(c2),   .Y(sum[2]), .Cout(c3));
    full_adder FA3 (.A(state[3]), .B(1'b0), .Cin(c3),   .Y(sum[3]), .Cout(c4));
    full_adder FA4 (.A(state[4]), .B(1'b0), .Cin(c4),   .Y(sum[4]), .Cout(c5));
    full_adder FA5 (.A(state[5]), .B(1'b0), .Cin(c5),   .Y(sum[5]), .Cout());

    // Wrap back to 0 after reaching 59 (6'b111011)
    assign terminal   = state[5] & state[4] & state[3] & ~state[2] & state[1] & state[0];
    assign next_count = sum & {6{~terminal}};

    // Hold current state when en == 0; advance to next_count when en == 1
    assign d_in = en ? next_count : state;

    DFF DFF0 (.D(d_in[0]), .clk(clk), .rst(rst), .Q(state[0]));
    DFF DFF1 (.D(d_in[1]), .clk(clk), .rst(rst), .Q(state[1]));
    DFF DFF2 (.D(d_in[2]), .clk(clk), .rst(rst), .Q(state[2]));
    DFF DFF3 (.D(d_in[3]), .clk(clk), .rst(rst), .Q(state[3]));
    DFF DFF4 (.D(d_in[4]), .clk(clk), .rst(rst), .Q(state[4]));
    DFF DFF5 (.D(d_in[5]), .clk(clk), .rst(rst), .Q(state[5]));

endmodule



