`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.04.2026 02:15:35
// Design Name: 
// Module Name: controlador_display_sevenSeg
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


module controlador_display_sevenSeg(
    input logic clock, reset,
    input logic [31:0] HEX_in,
    output [7:0] anodes,
    output logic [6:0] segments
    );
    
    logic [3:0] Value_in000;
    logic [3:0] Value_in001;
    logic [3:0] Value_in010;
    logic [3:0] Value_in011;
    logic [3:0] Value_in100;
    logic [3:0] Value_in101;
    logic [3:0] Value_in110;
    logic [3:0] Value_in111;
    
    assign Value_in000 = HEX_in[3:0];
    assign Value_in001 = HEX_in[7:4];
    assign Value_in010 = HEX_in[11:8];
    assign Value_in011 = HEX_in[15:12];
    assign Value_in100 = HEX_in[19:16];
    assign Value_in101 = HEX_in[23:20];
    assign Value_in110 = HEX_in[27:24];
    assign Value_in111 = HEX_in[31:28];
    logic AN0, AN1, AN2, AN3, AN4, AN5, AN6, AN7, AN8;
    logic [3:0] BCD_in;
    logic [2:0] index;
    logic [7:0] one_hot_output;
    
    multiplexor_four_to_one multiplex_8_to_1(
        .sel(index),
        .A(Value_in000),
        .B(Value_in001),
        .C(Value_in010),
        .D(Value_in011),
        .E(Value_in100),
        .F(Value_in101),
        .G(Value_in110),
        .H(Value_in111),
        .out(BCD_in)
        );
        
    BCD_to_sevenSeg BCD_to_7seg (
        .BCD_in(BCD_in),
        .sevenSeg(segments)
        );
        
    N_bit_counter #(.n(3)) contador_de_n_bits(
       .clk(clock),
       .reset(reset),
       .count(index),
       .enable(1'b1)
    );
    
    binary_decoder Decoder_3_to_8(
        .binary_in(index),
        .one_hot_out(anodes)
    );   
    
endmodule
