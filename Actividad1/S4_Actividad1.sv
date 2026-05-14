`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.04.2026 13:31:09
// Design Name: 
// Module Name: S4_Actividad1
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


module S4_Actividad1(
    input logic clock, reset,
    input logic [31:0] HEX_in,
    output [7:0] anodes,
    output logic [6:0] segments
    );
    
    controlador_display_sevenSeg controlador_display_sevenSeg(
        .clock(clock),
        .reset(reset),
        .HEX_in(HEX_in),
        .anodes(anodes),
        .segments(segments)
        );
        
endmodule
