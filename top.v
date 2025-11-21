module top(
    input [0:0] sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);

    onehot onehot (
        .w(sw[0]),
        .clk(btnC),
        .reset(btnU),
        .z(led[0]),
        .state_output(led[6:2])
    );
    
    binary binary (
        .w(sw[0]),
        .clk(btnC),
        .reset(btnU),
        .z(led[1]),
        .state_out(led[9:7])
    );
    
endmodule