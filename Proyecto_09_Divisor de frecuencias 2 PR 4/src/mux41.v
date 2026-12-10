// Fecha: 28/09/2026
// Módulo: mux41c (Multiplexor 4:1 conductual)
// Descripción: Selecciona uno de los 4 bits de entrada mediante un selector de 2 bits.
module mux41c (
    input  wire [3:0] entrada,   // Bus de 4 entradas de datos
    input  wire [1:0] selector,  // Línea de selección de 2 bits (00 a 11)
    output reg        salida     // Salida multiplexada
);

    // Bloque combinacional sensible a cualquier cambio en las entradas
    always @(*) begin
        case (selector)
            2'd0:    salida = entrada[0];  // Selecciona bit 0
            2'd1:    salida = entrada[1];  // Selecciona bit 1
            2'd2:    salida = entrada[2];  // Selecciona bit 2
            2'd3:    salida = entrada[3];  // Selecciona bit 3
            default: salida = entrada[0];  // Valor por defecto (evita latches)
        endcase
    end

endmodule