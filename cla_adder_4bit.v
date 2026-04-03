`include "cla_generator.v"

module cla_adder_4bit (
    input wire [3:0] A,
    input wire [3:0] B,
    input wire Cin,
    output wire [3:0] S,
    output wire Cout
);

    wire [3:0] P;
    wire [3:0] G;
    wire [4:1] C;

    assign P = A ^ B;
    assign G = A & B;

    cla_generator clg (
        .P(P), .G(G), .Cin(Cin),
        .C(C)
    );

    assign S[0] = P[0] ^ Cin;
    assign S[1] = P[1] ^ C[1];
    assign S[2] = P[2] ^ C[2];
    assign S[3] = P[3] ^ C[3];

    assign Cout = C[4];

endmodule