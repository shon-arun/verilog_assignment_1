module full_adder_gate (
    input wire A, B, Cin,
    output wire S, Cout
);

    wire axorb;
    wire and1, and2;

    xor x1 (axorb, A, B);
    xor x2 (S, axorb, Cin);

    and a1 (and1, A, B);
    and a2 (and2, axorb, Cin);
    or  o1 (Cout, and1, and2);

endmodule