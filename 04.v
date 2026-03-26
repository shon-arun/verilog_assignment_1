// Y = (ABC) + (D + E + F)

module and_gate(output wire d, input wire a, b, c);
    assign d = a & b & c;
endmodule

module or_gate(output wire e, input wire a, b, c, d);
    assign e = a | b | c | d;
endmodule

module my_tb();
    reg A, B, C, D, E, F;
    wire Y, p;
    integer i;
    
    and_gate and1(.d(p), .a(A), .b(B), .c(C));
    or_gate  or1 (.e(Y), .a(p), .b(D), .c(E), .d(F));

    initial begin
        $dumpfile("04.vcd");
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
