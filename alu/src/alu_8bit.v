
module alu_8bit (
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire [3:0] alu_op,
    output reg  [7:0] result,
    output wire       zero,
    output reg        carry,
    output reg        overflow,
    output wire       negative
);

    // Registro temporal de 9 bits para capturar el bit de acarreo (carry)
    reg [8:0] temp_arith;

    always @(*) begin
        // Valores por defecto para evitar latches
        result     = 8'd0;
        carry      = 1'b0;
        overflow   = 1'b0;
        temp_arith = 9'd0;

    case (alu_op)
            4'b0000: begin // SUMA: A + B
                temp_arith = {1'b0, A} + {1'b0, B};
                result     = temp_arith[7:0];
                carry      = temp_arith[8];
                // Overflow con signo: (A+ y B+ -> R-) o (A- y B- -> R+)
                overflow   = (A[7] == B[7]) && (result[7] != A[7]);
            end

            4'b0001: begin // RESTA: A - B
                temp_arith = {1'b0, A} - {1'b0, B};
                result     = temp_arith[7:0];
                carry      = temp_arith[8]; // Borrow flag
                // Overflow con signo: (A+ y B- -> R-) o (A- y B+ -> R+)
                overflow   = (A[7] != B[7]) && (result[7] != A[7]);
            end

            4'b0010: result = A & B;                 // AND
            4'b0011: result = A | B;                 // OR
            4'b0100: result = A ^ B;                 // XOR
            4'b0101: result = ~A;                    // NOT A

            4'b0110: begin                           // Shift Left (SHL)
                carry  = A[7];
                result = A << 1;
            end

            4'b0111: begin                           // Shift Right (SHR)
                carry  = A[0];
                result = A >> 1;
            end

            4'b1000: begin                           // Comparación (A < B)
                result = (A < B) ? 8'd1 : 8'd0;
            end

            default: result = 8'd0;
        endcase
    end

   // Banderas derivadas directamente del resultado
    assign zero     = (result == 8'd0);
    assign negative = result[7];

endmodule