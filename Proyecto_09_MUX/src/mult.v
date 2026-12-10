// Módulo: mux4lc (Divisor de frecuencia por contador binario)
// Descripción: Divide la frecuencia del reloj base mediante un contador de 28 bits y extrae 4 derivaciones.
module mux4lc (
    input  wire clk,        // Reloj maestro de entrada
    input  wire clr,        // Reset asíncrono activo en alto
    output wire clk421875,  // Salida dividida (bit 22 del contador)
    output wire clk1647,    // Salida dividida (bit 23 del contador)
    output wire clk080,     // Salida dividida (bit 24 del contador, ~0.8 Hz)
    output wire clk020      // Salida dividida (bit 25 del contador, ~0.2 Hz)
);

    // Registro contador de 28 bits
    reg [27:0] q;

    // Lógica secuencial: incremento síncrono y limpieza asíncrona
    always @(posedge clk or posedge clr) begin
        if (clr == 1'b1)
            q <= 28'd0;       // Reinicia el contador a cero
        else
            q <= q + 1'b1;    // Incrementa en cada flanco positivo de reloj
    end

    // Asignación continua de bits específicos del contador a las salidas
    assign clk421875 = q[22];  // Frecuencia base / 2^23
    assign clk1647   = q[23];  // Frecuencia base / 2^24
    assign clk080    = q[24];  // Frecuencia base / 2^25
    assign clk020    = q[25];  // Frecuencia base / 2^26

endmodule