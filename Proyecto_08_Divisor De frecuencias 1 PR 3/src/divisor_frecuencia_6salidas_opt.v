// Módulo: divisor_frecuencia_6salidas_opt
// Descripción: Genera 6 señales de reloj divididas a partir de un reloj base de 27 MHz.
module divisor_frecuencia_6salidas_opt(
    input  wire clk_27mhz,  // Reloj maestro de entrada (27 MHz)
    input  wire reset,      // Reset asíncrono activo en alto
    output wire clk_13m5,   // Salida dividida (toggle cada 1 ciclo)
    output wire clk_1m,     // Salida dividida (toggle cada 27 ciclos)
    output wire clk_100k,   // Salida dividida (toggle cada 270 ciclos)
    output wire clk_1k,     // Salida dividida (toggle cada 27,000 ciclos)
    output wire clk_10hz,   // Salida dividida (toggle cada 2,700,000 ciclos)
    output wire clk_1hz     // Salida dividida (toggle cada 27,000,000 ciclos)
);

    // Registros internos
    reg [24:0] counter;  // Contador de 25 bits (rango: 0 a 33,554,431)
    reg [5:0]  outputs;  // Registro de estado para las 6 señales de salida

    // Lógica secuencial síncrona con reset asíncrono
    always @(posedge clk_27mhz or posedge reset) begin
        if (reset) begin
            counter <= 25'd0;      // Reinicia el contador
            outputs <= 6'b000000;  // Pone todas las salidas en bajo
        end else begin
            counter <= counter + 1'b1;  // Incrementa en cada flanco positivo

            // Conmutación (toggle) condicional según múltiplos del contador
            if (counter % 1 == 0)          outputs[0] <= ~outputs[0];
            if (counter % 27 == 0)         outputs[1] <= ~outputs[1];
            if (counter % 270 == 0)        outputs[2] <= ~outputs[2];
            if (counter % 27_000 == 0)     outputs[3] <= ~outputs[3];
            if (counter % 2_700_000 == 0)  outputs[4] <= ~outputs[4];
            if (counter % 27_000_000 == 0) outputs[5] <= ~outputs[5];
        end
    end

    // Asignación continua de los registros a los puertos de salida
    assign clk_13m5 = outputs[0];
    assign clk_1m   = outputs[1];
    assign clk_100k = outputs[2];
    assign clk_1k   = outputs[3];
    assign clk_10hz = outputs[4];
    assign clk_1hz  = outputs[5];

endmodule