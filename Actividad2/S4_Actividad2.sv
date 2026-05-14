`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.04.2026 03:06:02
// Design Name: 
// Module Name: S4_Actividad2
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


module S4_Actividad2 #(parameter n = 32)(
    input logic clock, reset, enable, load, inc,
    input logic  [n-1:0] load_ref_value,
    output logic [n-1:0] counterN,
    output logic threshold
    );
    
    logic [n-1:0] count_next;
    logic [2:0] selector;
    assign selector[2] = enable;
    assign selector[1] = inc;
    assign selector[0] = load;
    
    always_ff @(posedge clock) begin
        if(~reset) begin
            counterN <= 'b0;
            threshold <= 1'b0;
        end else begin
            counterN <= count_next;
            threshold <= (count_next > load_ref_value);
        end
    end
    
    always_comb begin
        case(selector)
            3'b000 : count_next = counterN;
            3'b001 : count_next = load_ref_value;
            3'b010 : count_next = counterN;
            3'b011 : count_next = load_ref_value;
            3'b100 : count_next = counterN - 1;
            3'b101 : count_next = counterN - 1;
            3'b110 : count_next = counterN + 1;
            3'b111 : count_next = counterN + 1;
            default : count_next = counterN;
        endcase
    end
endmodule
