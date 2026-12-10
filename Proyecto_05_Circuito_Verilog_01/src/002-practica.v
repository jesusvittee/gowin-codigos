// Módulo: practica002
// Descripción: Implementa simultáneamente las compuertas lógicas AND y OR de 2 entradas.
module practica002(
    input  wire a,      // Primera entrada lógica
    input  wire b,      // Segunda entrada lógica
    output wire f_and,  // Salida AND (a · b)
    output wire f_or    // Salida OR  (a + b)
);

    // Asignación continua (lógica combinacional)
    assign f_and = a & b;  // Alto (1) solo si ambas entradas son 1
    assign f_or  = a | b;  // Alto (1) si al menos una entrada es 1

endmodule