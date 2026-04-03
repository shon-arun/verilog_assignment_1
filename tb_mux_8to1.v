`timescale 1ns / 1ps

`include "mux_8to1.v"

module tb_mux_8to1;
    reg [7:0] d;
    reg [2:0] sel;
    wire y;
    integer i;

    mux_8to1 dut (
        .d(d), .sel(sel), .y(y)
    );

    initial begin
        $dumpfile("tb_mux_8to1.vcd");
        $dumpvars(0, tb_mux_8to1);
        
        $monitor("sel=%b | d=%b | y=%b", sel, d, y);
        
        d = 8'b11001010;
        
        for (i = 0; i < 8; i = i + 1) begin
            sel = i[2:0];
            #10;
        end

        $finish;
    end
endmodule