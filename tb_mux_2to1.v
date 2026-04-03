`timescale 1ns / 1ps

`include "mux_2to1.v"

module tb_mux_2to1;
    reg d0, d1, sel;
    wire y;

    mux_2to1 dut (
        .d0(d0), .d1(d1), .sel(sel), .y(y)
    );

    initial begin
        $dumpfile("tb_mux_2to1.vcd");
        $dumpvars(0, tb_mux_2to1);
        
        $monitor("sel=%b | d1=%b, d0=%b | y=%b", sel, d1, d0, y);
        
        d0=1; d1=0; sel=0; #10;
        d0=1; d1=0; sel=1; #10;
        d0=0; d1=1; sel=0; #10;
        d0=0; d1=1; sel=1; #10;

        $finish;
    end
endmodule