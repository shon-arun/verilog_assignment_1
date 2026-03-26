// Y = (A + B)(CD)(E + F)

module and_gate(output wire out, input wire in1, in2, in3, in4);
    assign out = in1 & in2 & in3 & in4;
endmodule

module or_gate(output wire out, input wire in1, in2);
    assign out = in1 | in2;
endmodule

module my_tb();
    reg A, B, C, D, E, F;
    wire Y, p, q;
    integer i;

    or_gate  or1 (.out(p), .in1(A), .in2(B));
    or_gate  or2 (.out(q), .in1(E), .in2(F));
    and_gate and1(.out(Y), .in1(p), .in2(C), .in3(D), .in4(q));

    initial begin
        $dumpfile("05.vcd");
        $dumpvars(0, my_tb);
        $monitor ("Y is %b, A is %b, B is %b, C is %b, D is %b, E is %b, F is %b", Y, A, B, C, D, E, F);
    end

    initial begin
        for (i = 0; i < 64; i = i + 1) begin
            {A, B, C, D, E, F} = i;
            #10;
        end
        $finish;
    end
endmodule
