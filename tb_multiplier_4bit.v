`timescale 1ns / 1ps

`include "multiplier_4bit.v"

module tb_multiplier_4bit;
    reg [3:0] A, B;
    wire [7:0] P;

    multiplier_4bit dut (
        .A(A), .B(B), .P(P)
    );

    initial begin
        $dumpfile("tb_multiplier_4bit.vcd");
        $dumpvars(0, tb_multiplier_4bit);
        
        $monitor("A=%d, B=%d | Product=%d", A, B, P);
        
        A = 4'd0; B = 4'd5; #10;
        A = 4'd3; B = 4'd2; #10;
        A = 4'd5; B = 4'd4; #10;
        A = 4'd9; B = 4'd7; #10;
        A = 4'd8; B = 4'd2; #10;
        A = 4'd15; B = 4'd15; #10;

        $finish;
    end
endmodule