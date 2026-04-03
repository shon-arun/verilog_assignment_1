`timescale 1ns / 1ps

`include "mux_8x1_logic.v"

module tb_mux_8x1_logic;
    reg A, B, C, D;
    wire F;
    integer i;

    mux_8x1_logic dut (
        .A(A), .B(B), .C(C), .D(D),
        .F(F)
    );

    initial begin
        $dumpfile("tb_mux_8x1_logic.vcd");
        $dumpvars(0, tb_mux_8x1_logic);
        
        $monitor("A=%b, B=%b, C=%b, D=%b | F=%b", A, B, C, D, F);
        
        for (i = 0; i < 16; i = i + 1) begin
            {A, B, C, D} = i[3:0];
            #10;
        end

        $finish;
    end
endmodule