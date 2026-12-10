// Módulo: clkdiv (Divisor de frecuencia)
// Descripción: Divide la frecuencia del reloj base utilizando un contador binario de 28 bits.
module clkdiv (
    input  wire clk,     // Reloj maestro de entrada
    input  wire clr,     // Reset asíncrono activo en alto
    output wire clk020   // Salida de reloj dividida (bit 23 del contador)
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

    // Asignación continua de la salida dividida (Frecuencia base / 2^24)
    assign clk020 = q[23];

endmodule