// Módulo: contador4bits
// Descripción: Contador binario ascendente de 4 bits (0 a 15) con reset asíncrono.
module contador4bits (
    input  wire       clk,   // Reloj de entrada (incrementa en flanco positivo)
    input  wire       rst,   // Reset asíncrono activo en alto
    output reg  [3:0] count  // Salida de cuenta actual de 4 bits (0000 a 1111)
);

    // Lógica secuencial: conteo síncrono y reinicio asíncrono
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 4'b0000;        // Reinicia la cuenta a 0
        end else begin
            count <= count + 1'b1;   // Incrementa la cuenta en 1 (desborda a 0 tras 15)
        end
    end

endmodule