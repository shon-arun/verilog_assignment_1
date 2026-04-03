`timescale 1ns / 1ps

`include "mux_logic.v"

module tb_mux_logic;
    reg x, y, z;
    wire F;
    integer i;

    mux_logic dut (
        .x(x), .y(y), .z(z),
        .F(F)
    );

    initial begin
        $dumpfile("tb_mux_logic.vcd");
        $dumpvars(0, tb_mux_logic);
        
        $monitor("x=%b, y=%b, z=%b | F=%b", x, y, z, F);
        
        for (i = 0; i < 8; i = i + 1) begin
            {x, y, z} = i[2:0];
            #10;
        end

        $finish;
    end
endmodule