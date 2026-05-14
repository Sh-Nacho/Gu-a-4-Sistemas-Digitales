`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.04.2026 16:23:00
// Design Name: 
// Module Name: N_bit_counter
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


module N_bit_counter #(parameter n = 4)(
    input logic clk, reset, enable,
    output logic [n-1: 0] count
    );
    
    logic [n-1:0] count_next;
    
    always_ff @(posedge clk) begin
        if(reset)
            count <= 'b0;
        else if(enable)
            count <= count_next;
    end 
    
    always_comb begin 
        if(enable==1'b1) begin  
            count_next = count + 1;
        end else begin
        count_next = count;
        end  
    end  
endmodule
