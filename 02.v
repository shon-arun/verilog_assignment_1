// Y = (ABC') + (DEF)

module not_gate(output wire b, input wire a);
    assign b = ~a;
endmodule

module or_gate(output wire c, input wire a, b);
    assign c = a | b;
endmodule

module and_gate(output wire d, input wire a, b, c);
    assign d = a & b & c;
endmodule

module my_tb();
    reg A, B, C, D, E, F;
    wire Y, p, q, r;
    integer i;

    not_gate not1(.b(p), .a(C));
    and_gate and1(.d(q), .a(A), .b(B), .c(p));
    and_gate and2(.d(r), .a(D), .b(E), .c(F));
    or_gate  or1 (.c(Y), .a(q), .b(r));

    initial begin
        $dumpfile("02.vcd");
        $dumpvars(0, my_tb);
        $monitor("Y is %b, A is %b, B is %b, C is %b, D is %b, E is %b, F is %b", Y, A, B, C, D, E, F);
    end

    initial begin
        for (i = 0; i < 64; i = i + 1) begin
            {A, B, C, D, E, F} = i;
            #10;
        end
        $finish;
    end
endmodule
