module and_gate (d, a, b, c);
    input wire a, b, c;
    output d;

    assign d = a & b & c;
endmodule

module or_gate (d, a, b, c);
    input wire a, b, c;
    output d;

    assign d = a | b | c;
endmodule

module my_tb;
    reg a1, b1, c1, d1, e1, f1;
    wire p, q, r, y;

    and_gate and1(p, a1, b1, c1);
    and_gate and2(q, c1, d1, e1);
    and_gate and3(r, d1, e1, f1);

    or_gate or1(y, p, q, r);

    initial begin
        $dumpfile("ag1.vcd");
        $dumpvars(0, my_tb);
        $monitor("y is %b, a1 is %b, b1 is %b, c1 is %b, d1 is %b, e1 is %b, f1 is %b", y, a1, b1, c1, d1, e1, f1);

        a1 = 0; b1 = 0; c1 = 0; d1 = 0; e1 = 0; f1 = 0;#15;
        a1 = 0; b1 = 0; c1 = 1; d1 = 0; e1 = 0; f1 = 0;#15;
        a1 = 0; b1 = 0; c1 = 1; d1 = 1; e1 = 1; f1 = 0;#15;
        $finish;
    end
endmodule