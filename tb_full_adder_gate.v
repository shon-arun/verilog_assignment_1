`timescale 1ns / 1ps

`include "full_adder_gate.v"

module tb_full_adder_gate;
    reg A, B, Cin;
    wire S, Cout;
    integer i;

    full_adder_gate dut (
        .A(A), .B(B), .Cin(Cin),
        .S(S), .Cout(Cout)
    );

    initial begin
        $dumpfile("tb_full_adder_gate.vcd");
        $dumpvars(0, tb_full_adder_gate);        
        $monitor(" %b %b  %b    | %b    %b", A, B, Cin, S, Cout);
        
        $display("-------------------");
        $display(" Inputs    | Out   ");
        $display(" A B Cin   | S Cout");
        $display("-------------------");

        for (i = 0; i < 8; i = i + 1) begin
            {A, B, Cin} = i[2:0];
            #10; 
        end

        $display("-------------------");
        $finish;
    end

endmodule
