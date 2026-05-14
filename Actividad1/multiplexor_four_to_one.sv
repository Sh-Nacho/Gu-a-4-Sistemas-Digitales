`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.04.2026 23:44:50
// Design Name: 
// Module Name: multiplexor_four_to_one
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


module multiplexor_four_to_one(
input logic [3:0] A, B, C, D, E, F, G, H,
input logic [2:0] sel,
output logic [3:0] out
    );
always_comb begin
        case(sel)
            3'b000 : out = A;
            3'b001 : out = B;
            3'b010 : out = C;
            3'b011 : out = D;
            3'b100 : out = E;
            3'b101 : out = F;
            3'b110 : out = G;
            3'b111 : out = H;
            default : out = A; 
        endcase
    end
endmodule
