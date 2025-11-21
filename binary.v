module binary (
    input w, clk, reset,
    output z,
    output [2:0] state_out
);
    wire [2:0] current_state;
    wire [2:0] next_state;
    
    dff dff0(
        .Default(1'b0),
        .clk(clk),
        .reset(reset),
        .D(next_state[0]),
        .Q(current_state[0])
    );
    dff dff1(
        .Default(1'b0),
        .clk(clk),
        .reset(reset),
        .D(next_state[1]),
        .Q(current_state[1])
    );
    dff dff2(
        .Default(1'b0),
        .clk(clk),
        .reset(reset),
        .D(next_state[2]),
        .Q(current_state[2])
    );
    assign state_out = current_state;
    
    assign A = (current_state == 3'b000);
    assign B = (current_state == 3'b001);
    assign C = (current_state == 3'b010);
    assign D = (current_state == 3'b011);
    assign E = (current_state == 3'b100);

    assign z = C | E;
    
    assign next_state[0] = (~w & (A | D | E) | (w & (A | B | C)));
    assign next_state[1] = (~w & (B | C)) | (w & (A | B | C));
    assign next_state[2] = (w & (D | E));
    
endmodule