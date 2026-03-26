`timescale 1ns / 1ps

module seven_segment (
    input  wire [3:0] hex_in, 
    output reg  [6:0] seg_out 
);

    always @(*) begin
        case(hex_in)
            //                 abcdefg
            4'h0: seg_out = 7'b1111110; 
            4'h1: seg_out = 7'b0110000; 
            4'h2: seg_out = 7'b1101101; 
            4'h3: seg_out = 7'b1111001; 
            4'h4: seg_out = 7'b0110011; 
            4'h5: seg_out = 7'b1011011; 
            4'h6: seg_out = 7'b1011111; 
            4'h7: seg_out = 7'b1110000; 
            4'h8: seg_out = 7'b1111111; 
            4'h9: seg_out = 7'b1111011; 
            4'hA: seg_out = 7'b1110111; 
            4'hB: seg_out = 7'b0011111; 
            4'hC: seg_out = 7'b1001110; 
            4'hD: seg_out = 7'b0111101; 
            4'hE: seg_out = 7'b1001111; 
            4'hF: seg_out = 7'b1000111; 
            default: seg_out = 7'b0000000; 
        endcase
    end

endmodule

module seven_segment_tb;
    reg [3:0] tb_hex_in;
    wire [6:0] tb_seg_out;
    integer i;
\
    seven_segment uut (
        .hex_in(tb_hex_in),
        .seg_out(tb_seg_out)
    );

    initial begin
        $dumpfile("seven_segment_waveform.vcd");
        $dumpvars(0, seven_segment_tb);

        $display("Time\t Hex In\t Segments (a b c d e f g)");
        $display("-----------------------------------------");
        
        $monitor("%0t\t %h\t    %b", $time, tb_hex_in, tb_seg_out);
        for (i = 0; i < 16; i = i + 1) begin
            tb_hex_in = i;
            #10;
        end
        
        $display("Simulation complete.");
        $finish;
    end

endmodule
