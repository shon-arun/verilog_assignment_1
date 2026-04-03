`timescale 1ns / 1ps

`include "comparator_4bit.v"

module tb_comparator_4bit;
    reg [3:0] A, B;
    wire A_eq_B, A_gt_B, A_lt_B;

    comparator_4bit dut (
        .A(A), .B(B),
        .A_eq_B(A_eq_B), .A_gt_B(A_gt_B), .A_lt_B(A_lt_B)
    );

    initial begin
        $dumpfile("tb_comparator_4bit.vcd");
        $dumpvars(0, tb_comparator_4bit);
        
        $monitor("A=%d, B=%d | eq=%b, gt=%b, lt=%b", A, B, A_eq_B, A_gt_B, A_lt_B);
        
        A = 4'd5;  B = 4'd5;  #10;
        A = 4'd8;  B = 4'd3;  #10;
        A = 4'd2;  B = 4'd9;  #10;
        A = 4'd15; B = 4'd15; #10;
        A = 4'd0;  B = 4'd1;  #10;
        A = 4'd10; B = 4'd6;  #10;

        $finish;
    end
endmodule