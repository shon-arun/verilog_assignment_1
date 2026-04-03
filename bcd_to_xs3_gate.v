module bcd_to_xs3_gate (
    input wire A, B, C, D,
    output wire w, x, y, z
);

    wire not_B;
    wire c_or_d, not_c_or_d;
    wire c_and_d;
    wire x_term1, x_term2;
    wire w_term1;
    
    or  o1 (c_or_d, C, D);
    not n2 (not_c_or_d, c_or_d);

    not n3 (not_B, B);

    // --- z = D' ---
    not n1 (z, D);

    // --- y = CD + (C+D)' ---
    and a1 (c_and_d, C, D);
    or  o2 (y, c_and_d, not_c_or_d);

    // --- x = B'(C+D) + B(C+D)' ---
    and a2 (x_term1, not_B, c_or_d);
    and a3 (x_term2, B, not_c_or_d);
    or  o3 (x, x_term1, x_term2);

    // --- w = A + B(C+D) ---
    and a4 (w_term1, B, c_or_d);
    or  o4 (w, A, w_term1);

endmodule
