// Módulo: practica003
// Descripción: Implementa un circuito votador por mayoría de 3 entradas (alto si 2 o más entradas son 1).
module practica003(
    input  wire a,  // Primera entrada lógica
    input  wire b,  // Segunda entrada lógica
    input  wire c,  // Tercera entrada lógica
    output wire z   // Salida de mayoría: (a·b) + (a·c) + (b·c)
);

    // Asignación continua (lógica combinacional)
    assign z = (a & b) | (a & c) | (b & c);  // Alto (1) cuando al menos dos entradas están en alto

endmodule