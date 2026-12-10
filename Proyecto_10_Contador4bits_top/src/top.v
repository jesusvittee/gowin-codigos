// Módulo: top (Módulo jerárquico principal)
// Descripción: Interconecta el divisor de frecuencia con el contador de 4 bits para visualizar la cuenta en LEDs.
module top (
    input  wire       reloj,      // Reloj maestro de entrada
    input  wire       resetClk,   // Reset para el divisor de frecuencia
    input  wire       resetCont,  // Reset para el contador de 4 bits
    output wire       clksal,     // Salida de monitoreo de la señal de reloj dividida
    output wire [3:0] leds        // Salida de 4 bits hacia los LEDs físicos
);

    // Señal interna de interconexión
    wire pulsos;  // Transporta los pulsos divididos del divisor al contador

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
        .count (leds)
    );

    // Asignación continua para monitorear el reloj dividido en un pin externo
    assign clksal = pulsos;

endmodule