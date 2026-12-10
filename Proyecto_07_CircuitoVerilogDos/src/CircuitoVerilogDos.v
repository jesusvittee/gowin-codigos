// Módulo: circuitoLogico2
// Descripción: Evalúa una función lógica combinacional de 3 variables mediante compuertas OR, XOR, NOR y NAND.
module circuitoLogico2 (
    input  wire a,  // Primera entrada lógica
    input  wire b,  // Segunda entrada lógica
    input  wire c,  // Tercera entrada lógica
    output wire z   // Salida resultante: ¬((a + b) · (b ⊕ c) · ¬(a + b + c))
);

    // Asignación continua (lógica combinacional)
    assign z = ~((a | b) & (b ^ c) & ~(a | b | c));  // NAND de tres términos: OR(a,b), XOR(b,c) y NOR(a,b,c)

endmodule