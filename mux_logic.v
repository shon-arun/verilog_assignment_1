module mux_logic (
    input wire x, y, z,
    output wire F
);

    wire [3:0] d;
    
    assign d[0] = z;
    assign d[1] = ~z;
    assign d[2] = 1'b0;
    assign d[3] = 1'b1;

    assign F = d[{x, y}];

endmodule