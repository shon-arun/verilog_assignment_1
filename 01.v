// Y = (A + B' + C)(D + E + F)

module and_gate (output wire c, input wire a, b);
    assign c = a & b;
endmodule

module or_gate (output wire d, input wire a, b, c);
    assign d = a | b | c;
endmodule

module not_gate (output b, input wire a);
    assign b = ~a;
endmodule

module my_tb;
    reg a1, b1, c1, d1, e1, f1;
    wire p, q, r, y;

    not_gate not1(.b(p), .a(b1));
    or_gate  or1 (.d(q), .a(a1), .b(p),  .c(c1));
    or_gate  or2 (.d(r), .a(d1), .b(e1), .c(f1));
    and_gate and1(.c(y), .a(q),  .b(r));

    integer i;

    initial begin
      $dumpfile("01.vcd");
      $dumpvars(0, my_tb);
      $monitor("y is %b, a1 is %b, b1 is %b, c1 is %b, d1 is %b, e1 is %b, f1 is %b", y, a1, b1, c1, d1, e1, f1);
    end

    initial begin
      for (i = 0; i < 64; i = i + 1)  begin
          {a1, b1, c1, d1, e1, f1} = i;
          #10;
        end
      $finish;
    end
endmodule