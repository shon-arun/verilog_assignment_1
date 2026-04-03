module mux_8x1_logic (
    input wire A, B, C, D,
    output wire F
);

    wire [7:0] data_in;

    assign data_in[0] = D;
    assign data_in[1] = D;
    assign data_in[2] = ~D;
    assign data_in[3] = 1'b0;
    assign data_in[4] = 1'b0;
    assign data_in[5] = D;
    assign data_in[6] = 1'b1;
    assign data_in[7] = 1'b1;

    assign F = data_in[{A, B, C}];

endmodule