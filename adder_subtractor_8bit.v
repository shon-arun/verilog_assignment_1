`include "full_adder_hier.v"

module adder_subtractor_8bit (
    input wire [7:0] A,
    input wire [7:0] B,
    input wire SUB,
    output wire [7:0] Result,
    output wire Cout
);

    wire [7:0] b_xor;
    wire c1, c2, c3, c4, c5, c6, c7;

    xor x0 (b_xor[0], B[0], SUB);
    xor x1 (b_xor[1], B[1], SUB);
    xor x2 (b_xor[2], B[2], SUB);
    xor x3 (b_xor[3], B[3], SUB);
    xor x4 (b_xor[4], B[4], SUB);
    xor x5 (b_xor[5], B[5], SUB);
    xor x6 (b_xor[6], B[6], SUB);
    xor x7 (b_xor[7], B[7], SUB);

    // Instantiate 8 full adders. 
    // Notice that 'SUB' goes directly into the Cin of the very first adder!
    full_adder_hier fa0 (.A(A[0]), .B(b_xor[0]), .Cin(SUB), .S(Result[0]), .Cout(c1));
    full_adder_hier fa1 (.A(A[1]), .B(b_xor[1]), .Cin(c1),  .S(Result[1]), .Cout(c2));
    full_adder_hier fa2 (.A(A[2]), .B(b_xor[2]), .Cin(c2),  .S(Result[2]), .Cout(c3));
    full_adder_hier fa3 (.A(A[3]), .B(b_xor[3]), .Cin(c3),  .S(Result[3]), .Cout(c4));
    full_adder_hier fa4 (.A(A[4]), .B(b_xor[4]), .Cin(c4),  .S(Result[4]), .Cout(c5));
    full_adder_hier fa5 (.A(A[5]), .B(b_xor[5]), .Cin(c5),  .S(Result[5]), .Cout(c6));
    full_adder_hier fa6 (.A(A[6]), .B(b_xor[6]), .Cin(c6),  .S(Result[6]), .Cout(c7));
    full_adder_hier fa7 (.A(A[7]), .B(b_xor[7]), .Cin(c7),  .S(Result[7]), .Cout(Cout));

endmodule