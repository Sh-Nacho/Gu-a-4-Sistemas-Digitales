`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.04.2026 15:02:37
// Design Name: 
// Module Name: binary_decoder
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


module binary_decoder(
    input logic [2:0] binary_in,
    output logic [7:0] one_hot_out 
    );
    
    always_comb begin
        case(binary_in)
            3'b000 : one_hot_out = ~8'b00000001;
            3'b001 : one_hot_out = ~8'b00000010;
            3'b010 : one_hot_out = ~8'b00000100;
            3'b011 : one_hot_out = ~8'b00001000;
            3'b100 : one_hot_out = ~8'b00010000;
            3'b101 : one_hot_out = ~8'b00100000;
            3'b110 : one_hot_out = ~8'b01000000;
            3'b111 : one_hot_out = ~8'b10000000;
            default : one_hot_out = ~8'b00000001;
        endcase    
    end
endmodule
