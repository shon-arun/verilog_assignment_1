module multiplier_4bit (
    input wire [3:0] A,
    input wire [3:0] B,
    output wire [7:0] P
);

    wire [3:0] pp0 = B[0] ? A : 4'b0000;
    wire [3:0] pp1 = B[1] ? A : 4'b0000;
    wire [3:0] pp2 = B[2] ? A : 4'b0000;
    wire [3:0] pp3 = B[3] ? A : 4'b0000;

    assign P = {4'b0000, pp0} +               
               {3'b000, pp1, 1'b0} +          
               {2'b00, pp2, 2'b00} +          
               {1'b0, pp3, 3'b000};           

endmodule