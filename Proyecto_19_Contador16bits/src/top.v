// Actividad 1 a 1 octubre 2026
module top (
    input wire reloj,
    input wire resetClk,
    input wire resetCont,
    output wire clksal,
    output wire [15:0] leds
    );

    wire pulsos;
    wire [15:0] cuenta;

    //  divisor de frecuencia
    clkdiv instanceDivFrec01 (
        .clk(reloj),
        .clr(resetClk),
        .clk020(pulsos)
    );

    // Contador 8 bits
    contador16bits instanceCont5bits (
        .clk(pulsos),
        .rst(resetCont),
        .count(cuenta) // 
    );
    
// Invertir la salida para los LEDs
    assign leds = cuenta;
    assign clksal = pulsos;
endmodule