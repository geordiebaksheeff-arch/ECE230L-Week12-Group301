module binary(
    input w,
    input clk,
    input reset,
    output z,
    output [2:0] state
);

    wire [2:0] next_state;

//dff storing state.
    dff bit0(
        .Default(1'b0),
        .D(next_state[0]),
        .clk(clk),
        .reset(reset),
        .Q(state[0])
    );

    dff bit1(
        .Default(1'b0),
        .D(next_state[1]),
        .clk(clk),
        .reset(reset),
        .Q(state[1])
    );

    dff bit2(
        .Default(1'b0),
        .D(next_state[2]),
        .clk(clk),
        .reset(reset),
        .Q(state[2])
    );


    assign next_state[2] = w & (state[2] | (state[1] & state[0]));
    assign next_state[1] = (state[1] ^ state[0]) | (w & ~state[2] & ~state[1]);
    assign next_state[0] = (~w & ((~state[1] & ~state[0]) | (state[1] & state[0]))) | (w & ~state[2] & (~state[1] | ~state[0]));

    assign z = state[2] | (state[1] & ~state[0]);

endmodule