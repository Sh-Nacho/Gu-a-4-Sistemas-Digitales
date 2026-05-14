`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.04.2026 15:29:20
// Design Name: 
// Module Name: BCD_to_sevenSeg
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module BCD_to_sevenSeg(
    input logic [3: 0] BCD_in,
    output logic [6: 0] sevenSeg
    );
    
always_comb begin
    case(BCD_in)
        4'h0: sevenSeg = 7'b0000001;//0
        4'h1: sevenSeg = 7'b1001111;//1
        4'h2: sevenSeg = 7'b0010010;//2
        4'h3: sevenSeg = 7'b0000110;//3
        4'h4: sevenSeg = 7'b1001100;//4
        4'h5: sevenSeg = 7'b0100100;//5
        4'h6: sevenSeg = 7'b0100000;//6
        4'h7: sevenSeg = 7'b0001111;//7
        4'h8: sevenSeg = 7'b0000000;//8
        4'h9: sevenSeg = 7'b0000100;//9
        4'ha: sevenSeg = 7'b0001000;//A
        4'hb: sevenSeg = 7'b1100000;//b
        4'hc: sevenSeg = 7'b0110001;//C
        4'hd: sevenSeg = 7'b1000010;//d
        4'he: sevenSeg = 7'b0110000;//E
        4'hf: sevenSeg = 7'b0111000;//F
        default: sevenSeg = 7'b0000001;//0
        endcase
    end
endmodule
