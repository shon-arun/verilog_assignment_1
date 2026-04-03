`timescale 1ns / 1ps

`include "bcd_to_xs3_gate.v"

module tb_bcd_to_xs3_gate;
    reg A, B, C, D;
    wire w, x, y, z;
    integer i;

    bcd_to_xs3_gate dut (
        .A(A), .B(B), .C(C), .D(D),
        .w(w), .x(x), .y(y), .z(z)
    );

    initial begin
        $dumpfile("tb_bcd_to_xs3_gate.vcd");
        $dumpvars(0, tb_bcd_to_xs3_gate);
        $monitor(" %b %b %b %b   | %b %b %b %b", A, B, C, D, w, x, y, z);

        $display("-------------------------");
        $display(" BCD Input | XS-3 Output ");
        $display(" A B C D   | w x y z     ");
        $display("-------------------------");

        for (i = 0; i < 10; i = i + 1) begin
            {A, B, C, D} = i[3:0];
            #10; 
        end

        $display("-------------------------");
        $finish;
    end

endmodule