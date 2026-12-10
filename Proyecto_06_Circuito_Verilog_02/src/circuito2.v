// Módulo: circuitoLogico
// Descripción: Evalúa una función lógica combinacional de 3 variables mediante compuertas básicas.
module circuitoLogico(
    input  wire a,  // Primera entrada lógica
    input  wire b,  // Segunda entrada lógica
    input  wire c,  // Tercera entrada lógica
    output wire x   // Salida resultante: ¬((a·¬b) + (b+c)) + (b ⊕ ¬c)
);

    // Asignación continua (lógica combinacional)
    assign x = ~((a & ~b) | (b | c)) | (b ^ ~c);  // Combina operaciones NOR, AND, OR y XNOR

endmodule