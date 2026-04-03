`timescale 1ns / 1ps

`include "mux_4to1.v"

module tb_mux_4to1;
    reg [3:0] d;
    reg [1:0] sel;
    wire y;
    integer i;

    mux_4to1 dut (
        .d(d), .sel(sel), .y(y)
    );

    initial begin
        $dumpfile("tb_mux_4to1.vcd");
        $dumpvars(0, tb_mux_4to1);
        
        $monitor("sel=%b | d=%b | y=%b", sel, d, y);
        
        d = 4'b1010; 
        
        for (i = 0; i < 4; i = i + 1) begin
            sel = i[1:0];
            #10;
        end

        $finish;
    end
endmodule