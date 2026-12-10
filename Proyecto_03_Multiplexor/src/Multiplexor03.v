// Módulo: sumatoria (Multiplexor 2:1)
// Descripción: Selecciona entre dos entradas (a, b) mediante una señal de control (s).
module sumatoria (
    input  wire s,    // Línea de selección (0 -> a, 1 -> b)
    input  wire a,    // Entrada de datos 0
    input  wire b,    // Entrada de datos 1
    output wire or1   // Salida multiplexada: (¬s · a) + (s · b)
);

    // Asignación continua (lógica combinacional)
    assign or1 = (~s & a) | (s & b);  // Si s=0 sale 'a'; si s=1 sale 'b'

endmodule