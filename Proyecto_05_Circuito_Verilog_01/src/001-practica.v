// Módulo: practica001
// Descripción: Implementa una compuerta inversora (NOT) de 1 bit.
module practica001(
    input  wire a,  // Entrada lógica
    output wire z   // Salida invertida (z = ¬a)
);

    // Asignación continua (lógica combinacional)
    assign z = ~a;  // Niega el valor lógico de la entrada

endmodule