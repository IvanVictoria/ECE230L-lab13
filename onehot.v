module onehot (
    input w, clk, reset,
    output z,
    output [4:0] state_output
);
    wire A,B,C,D,E;
    wire A_next, B_next, C_next, D_next, E_next;
    
    dff dffA(
        .Default(1'b1),
        .clk(clk),
        .reset(reset),
        .D(A_next),
        .Q(A)
    );
    dff dffB(
        .Default(1'b0),
        .clk(clk),
        .reset(reset),
        .D(B_next),
        .Q(B)
    );
    dff dffC(
        .Default(1'b0),
        .clk(clk),
        .reset(reset),
        .D(C_next),
        .Q(C)
    );
    dff dffD(
        .Default(1'b0),
        .clk(clk),
        .reset(reset),
        .D(D_next),
        .Q(D)
    );
    dff dffE(
        .Default(1'b0),
        .clk(clk),
        .reset(reset),
        .D(E_next),
        .Q(E)
    );
    assign z = C | E;
    
    assign state_output = {E, D, C, B, A};
    
    assign A_next = 1'b0;
    assign B_next = (~w & A) | (~w & D) | (~w & E);
    assign C_next = (~w & B) | (~w & C);
    assign D_next = (w & A) | (w & B) | (w & C);
    assign E_next = (w & D) | (w & E);

endmodule