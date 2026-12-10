// Fecha: 1 de octubre de 2026 (Actividad 1)
// Módulo: top (Contador de 3 bits para LEDs activos en bajo)
// Descripción: Interconecta el divisor de frecuencia con un contador de 3 bits, invirtiendo la salida hacia los LEDs.
module top (
    input  wire       reloj,      // Reloj maestro de entrada
    input  wire       resetClk,   // Reset para el divisor de frecuencia
    input  wire       resetCont,  // Reset para el contador de 3 bits
    output wire       clksal,     // Salida de monitoreo de la señal de reloj dividida
    output wire [2:0] leds        // Salida invertida de 3 bits hacia los LEDs físicos (activo en bajo)
);

    // Señales internas de interconexión
    wire       pulsos;  // Transporta los pulsos divididos del divisor al contador
    wire [2:0] cuenta;  // Almacena el valor binario real de la cuenta (0 a 7)

    // Instancia 1: Divisor de frecuencia (genera la base de tiempo lenta)
    clkdiv instanceDivFrec01 (
        .clk    (reloj),
        .clr    (resetClk),
        .clk020 (pulsos)
    );

    // Instancia 2: Contador binario de 3 bits (incrementa con cada pulso)
    contador3bits instanceCont3bits (
        .clk   (pulsos),
        .rst   (resetCont),
        .count (cuenta)
    );

    // Asignaciones continuas de salida
    assign leds   = ~cuenta;  // Invierte los bits para tarjetas con LEDs en lógica negativa
    assign clksal = pulsos;   // Monitoreo externo del reloj dividido

endmodule