`timescale 1ns / 1ps

`include "adder_8bit.v"

module tb_adder_8bit;
    reg [7:0] A, B;
    reg Cin;
    wire [7:0] S;
    wire Cout;

    adder_8bit dut (
        .A(A), .B(B), .Cin(Cin),
        .S(S), .Cout(Cout)
    );

    initial begin
        $dumpfile("tb_adder_8bit.vcd");
        $dumpvars(0, tb_adder_8bit);
        
        $monitor("A=%d, B=%d, Cin=%b | Sum=%d, Cout=%b", A, B, Cin, S, Cout);

        $display("--------------------------------------------------");
        
        // Test 1: Simple addition (10 + 20 = 30)
        A = 8'd10; B = 8'd20; Cin = 1'b0; #10;
        
        // Test 2: Addition with a carry-in (50 + 50 + 1 = 101)
        A = 8'd50; B = 8'd50; Cin = 1'b1; #10;
        
        // Test 3: Overflow condition (255 is the max 8-bit value)
        A = 8'd255; B = 8'd1; Cin = 1'b0; #10;
        
        // Test 4: Maximum possible inputs (255 + 255 + 1 = 511)
        A = 8'd255; B = 8'd255; Cin = 1'b1; #10;

        $display("--------------------------------------------------");
        $finish;
    end
endmodule