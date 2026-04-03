`timescale 1ns / 1ps

`include "half_adder_gate.v"

module tb_half_adder_gate;
    reg A, B;
    wire S, C;
    integer i;

    half_adder_gate dut (
        .A(A), .B(B),
        .S(S), .C(C)
    );

    initial begin
        $dumpfile("tb_half_adder_gate.vcd");
        $dumpvars(0, tb_half_adder_gate);        
        $monitor(" %b %b   | %b %b", A, B, S, C);
        
        $display("-------------");
        $display(" Input | Out ");
        $display(" A B   | S C ");
        $display("-------------");

        for (i = 0; i < 4; i = i + 1) begin
            {A, B} = i[1:0];
            #10; 
        end

        $display("-------------");
        $finish;
    end

endmodule