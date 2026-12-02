module top(
    input sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);

  wire one_hot_z;
    wire binary_z;
    wire [4:0] one_hot_state;
    wire [2:0] binary_state;

// One-hot 
    one_hot one_hot0(
        .w(sw),
        .clk(btnC),
        .reset(btnU),
        .z(one_hot_z),
        .state(one_hot_state)
    );

// Binary 
    binary binary0(
        .w(sw),
        .clk(btnC),
        .reset(btnU),
        .z(binary_z),
        .state(binary_state)
    );

    assign led[0] = one_hot_z;
    assign led[1] = binary_z;
    assign led[6:2] = one_hot_state;
    assign led[9:7] = binary_state;

endmodule