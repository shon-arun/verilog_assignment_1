`timescale 1ns / 1ps

`include "comparator_4bit_gate.v"

module tb_comparator_4bit_gate;
    reg [3:0] A, B;
    wire eq, gt, lt;

    comparator_4bit_gate dut (
        .A(A), .B(B),
        .eq(eq), .gt(gt), .lt(lt)
    );

    initial begin
        $dumpfile("tb_comparator_4bit_gate.vcd");
        $dumpvars(0, tb_comparator_4bit_gate);
        
        $monitor("A=%d, B=%d | eq=%b, gt=%b, lt=%b", A, B, eq, gt, lt);
        
        A = 4'd5;  B = 4'd5;  #10;
        A = 4'd8;  B = 4'd3;  #10;
        A = 4'd2;  B = 4'd9;  #10;
        A = 4'd15; B = 4'd15; #10;
        A = 4'd0;  B = 4'd1;  #10;
        A = 4'd10; B = 4'd6;  #10;

        $finish;
    end
endmodule