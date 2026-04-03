`timescale 1ns / 1ps

`include "cla_adder_4bit.v"

module tb_cla_adder_4bit;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] S;
    wire Cout;

    cla_adder_4bit dut (
        .A(A), .B(B), .Cin(Cin),
        .S(S), .Cout(Cout)
    );

    initial begin
        $dumpfile("tb_cla_adder_4bit.vcd");
        $dumpvars(0, tb_cla_adder_4bit);
        
        $monitor("A=%d, B=%d, Cin=%b | Sum=%d, Cout=%b", 
                 A, B, Cin, S, Cout);

        $display("------------------------------------------------");
        
        A = 4'd5;  B = 4'd3;  Cin = 0; #10;
        A = 4'd10; B = 4'd2;  Cin = 0; #10;
        A = 4'd15; B = 4'd1;  Cin = 0; #10;
        A = 4'd7;  B = 4'd7;  Cin = 1; #10;
        
        $display("------------------------------------------------");
        $finish;
    end
endmodule