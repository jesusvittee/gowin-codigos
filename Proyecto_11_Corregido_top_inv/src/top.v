// Módulo: top (Contador modificado para LEDs activos en bajo)
// Descripción: Interconecta el divisor de frecuencia y el contador de 4 bits, invirtiendo la salida hacia los LEDs.
module top (
    input  wire       reloj,      // Reloj maestro de entrada
    input  wire       resetClk,   // Reset para el divisor de frecuencia
    input  wire       resetCont,  // Reset para el contador de 4 bits
    output wire       clksal,     // Salida de monitoreo de la señal de reloj dividida
    output wire [3:0] leds        // Salida invertida de 4 bits hacia los LEDs físicos (activo en bajo)
);

    // Señales internas de interconexión
    wire       pulsos;          // Transporta los pulsos divididos del divisor al contador
    wire [3:0] count_internal;  // Almacena el valor binario real de la cuenta

    // Instancia 1: Divisor de frecuencia (genera la base de tiempo lenta)
    clkdiv instanceDivFrec01 (
        .clk    (reloj),
        .clr    (resetClk),
        .clk020 (pulsos)
    );

    // Instancia 2: Contador binario de 4 bits (incrementa con cada pulso)
    contador4bits instanceCont4bits (
        .clk   (pulsos),
        .rst   (resetCont),
        .count (count_internal)
    );

    // Asignaciones continuas de salida
    assign leds   = ~count_internal;  // Invierte bits para tarjetas con LEDs en lógica negativa
    assign clksal = pulsos;           // Monitoreo externo del reloj dividido

endmodule