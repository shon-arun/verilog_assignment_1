`include "half_adder_gate.v"

module full_adder_hier (
    input wire A, B, Cin,
    output wire S, Cout
);

    wire s1, c1, c2;

    half_adder_gate ha1 (
        .A(A), .B(B),
        .S(s1), .C(c1)
    );

    half_adder_gate ha2 (
        .A(s1), .B(Cin),
        .S(S), .C(c2)
    );

    or o1 (Cout, c1, c2);

endmodule