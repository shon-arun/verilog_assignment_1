module half_adder_gate (
    input wire A, B,
    output wire S, C
);

    // --- S (Sum) = A ⊕ B ---
    xor x1 (S, A, B);

    // --- C (Carry) = A · B ---
    and a1 (C, A, B);

endmodule