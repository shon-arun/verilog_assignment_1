`timescale 1ns / 1ps

`include "adder_subtractor_8bit.v"

module tb_adder_subtractor_8bit;
    reg [7:0] A, B;
    reg SUB;
    wire [7:0] Result;
    wire Cout;

    adder_subtractor_8bit dut (
        .A(A), .B(B), .SUB(SUB),
        .Result(Result), .Cout(Cout)
    );

    initial begin
        $dumpfile("tb_adder_subtractor_8bit.vcd");
        $dumpvars(0, tb_adder_subtractor_8bit);
        
        // $signed() so the terminal prints negative numbers correctly
        $monitor("SUB=%b (%s) | A=%0d, B=%0d | Result=%0d", 
                 SUB, SUB ? "SUB" : "ADD", A, B, $signed(Result));

        $display("--------------------------------------------------");
        
        SUB = 1'b0;
        A = 8'd20; B = 8'd10; #10;
        A = 8'd50; B = 8'd50; #10;
        
        SUB = 1'b1;
        A = 8'd20; B = 8'd10; #10;
        A = 8'd50; B = 8'd50; #10;
        
        A = 8'd10; B = 8'd20; #10;
        
        $display("--------------------------------------------------");
        $finish;
    end
endmodule