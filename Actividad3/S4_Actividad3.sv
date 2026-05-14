`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.04.2026 23:40:31
// Design Name: 
// Module Name: S4_Actividad3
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


module S4_Actividad3 #(parameter M = 8)(
    input logic [M-1:0] A, B,
    input logic [1:0] OpCode,
    output logic [M-1:0] Result,
    output logic [5:0] Flags
    );
    
    //ALU LOGIC OPERATOR
    logic [M-1:0] and_operator;
    logic [M-1:0] or_operator;
    logic [M-1:0] sum_operator;
    logic [M-1:0] dif_operator;
    
    assign and_operator = A&B;
    assign or_operator = A|B;
    assign sum_operator = A+B;
    assign dif_operator = A-B;
    
    always_comb begin
        case(OpCode)
            2'b00 : Result = and_operator;
            2'b01 : Result = or_operator;
            2'b10 : Result = sum_operator;
            2'b11 : Result = dif_operator;
        endcase
    end
    
    //ALU FLAGS LOGIC
    logic Z, N, P, S, C, V;
    logic [M-1:0] S_flag_and;

    always_comb begin
        // ASIGNACIÓN FLAG Z (zero)
        if (Result == 'b0) begin // Cambiado total_result por Result para consistencia
            Z = 1'b1;
        end else begin
            Z = 1'b0;
        end

        // ASIGNACIÓN FLAG N (negativo)
        N = Result[M-1];

        // ASIGNACIÓN FLAG P (paridad)
        P = ~^Result;

        // ASIGNACIÓN FLAG S (potencia de 2)
        S_flag_and = (Result & (Result - 1));
        if (S_flag_and == 'b0 && Result != 0) begin
            S = 1'b1;
        end else begin
            S = 1'b0;
        end

        // ASIGNACIÓN DE FLAG C (Carry o Borrow)
        if (OpCode == 2'b10) begin
            if (Result < A || Result < B) begin
                C = 1'b1;
            end else begin
                C = 1'b0;
            end
        end else if (OpCode == 2'b11) begin
            if (A < B) begin
                C = 1'b1;
            end else begin
                C = 1'b0;
            end
        end else begin
            C = 1'b0; // Valor por defecto para otros OpCodes que no sean suma/resta
        end

        // ASIGNACIÓN DE FLAG V (Overflow) 
        if (OpCode == 2'b10) begin //Para operación suma      
            V = (A[M-1] == B[M-1]) && (A[M-1] != Result[M-1]);
        end else if (OpCode == 2'b11) begin //Para operación resta
                V = (A[M-1] != B[M-1]) && (A[M-1] != Result[M-1]);
            end else begin
            V = 1'b0; // Valor por defecto para otros OpCodes que no sean suma/resta
        end
    end // Fin always_comb
    
    assign Flags = {Z, N, P, S, C, V};
    
endmodule
