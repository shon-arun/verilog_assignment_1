`timescale 1ns / 1ps

`include "full_adder_hier.v"

module adder_8bit (
    input wire [7:0] A,
    input wire [7:0] B,
    input wire Cin,
    output wire [7:0] S,
    output wire Cout
);
    wire c1, c2, c3, c4, c5, c6, c7;

    full_adder_hier fa0 (.A(A[0]), .B(B[0]), .Cin(Cin), .S(S[0]), .Cout(c1));
    full_adder_hier fa1 (.A(A[1]), .B(B[1]), .Cin(c1),  .S(S[1]), .Cout(c2));
    full_adder_hier fa2 (.A(A[2]), .B(B[2]), .Cin(c2),  .S(S[2]), .Cout(c3));
    full_adder_hier fa3 (.A(A[3]), .B(B[3]), .Cin(c3),  .S(S[3]), .Cout(c4));
    full_adder_hier fa4 (.A(A[4]), .B(B[4]), .Cin(c4),  .S(S[4]), .Cout(c5));
    full_adder_hier fa5 (.A(A[5]), .B(B[5]), .Cin(c5),  .S(S[5]), .Cout(c6));
    full_adder_hier fa6 (.A(A[6]), .B(B[6]), .Cin(c6),  .S(S[6]), .Cout(c7));
    full_adder_hier fa7 (.A(A[7]), .B(B[7]), .Cin(c7),  .S(S[7]), .Cout(Cout));

endmodule