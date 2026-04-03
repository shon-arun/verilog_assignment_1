module comparator_4bit_gate (
    input wire [3:0] A,
    input wire [3:0] B,
    output wire eq,
    output wire gt,
    output wire lt
);

    wire x3, x2, x1, x0;
    wire not_A3, not_A2, not_A1, not_A0;
    wire not_B3, not_B2, not_B1, not_B0;

    wire gt3, gt2, gt1, gt0;
    wire lt3, lt2, lt1, lt0;

    wire gt_term2, gt_term1, gt_term0;
    wire lt_term2, lt_term1, lt_term0;

    xnor eq3 (x3, A[3], B[3]);
    xnor eq2 (x2, A[2], B[2]);
    xnor eq1 (x1, A[1], B[1]);
    xnor eq0 (x0, A[0], B[0]);

    and eq_out (eq, x3, x2, x1, x0);

    not nA3 (not_A3, A[3]);
    not nA2 (not_A2, A[2]);
    not nA1 (not_A1, A[1]);
    not nA0 (not_A0, A[0]);

    not nB3 (not_B3, B[3]);
    not nB2 (not_B2, B[2]);
    not nB1 (not_B1, B[1]);
    not nB0 (not_B0, B[0]);

    and a_gt3 (gt3, A[3], not_B3);
    and a_gt2 (gt2, A[2], not_B2);
    and a_gt1 (gt1, A[1], not_B1);
    and a_gt0 (gt0, A[0], not_B0);

    and a_lt3 (lt3, not_A3, B[3]);
    and a_lt2 (lt2, not_A2, B[2]);
    and a_lt1 (lt1, not_A1, B[1]);
    and a_lt0 (lt0, not_A0, B[0]);

    and a_gt_t2 (gt_term2, x3, gt2);
    and a_gt_t1 (gt_term1, x3, x2, gt1);
    and a_gt_t0 (gt_term0, x3, x2, x1, gt0);
    or  o_gt (gt, gt3, gt_term2, gt_term1, gt_term0);

    and a_lt_t2 (lt_term2, x3, lt2);
    and a_lt_t1 (lt_term1, x3, x2, lt1);
    and a_lt_t0 (lt_term0, x3, x2, x1, lt0);
    or  o_lt (lt, lt3, lt_term2, lt_term1, lt_term0);

endmodule