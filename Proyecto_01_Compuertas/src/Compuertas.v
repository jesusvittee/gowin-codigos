// Módulo: compuertas
// Descripción: Implementa las 6 compuertas lógicas básicas de 2 entradas (AND, NAND, OR, NOR, XOR, XNOR).
module compuertas(
    input  wire a,      // Primera entrada lógica
    input  wire b,      // Segunda entrada lógica
    output wire and1,   // Salida AND  (a · b)
    output wire nand1,  // Salida NAND ¬(a · b)
    output wire or1,    // Salida OR   (a + b)
    output wire nor1,   // Salida NOR  ¬(a + b)
    output wire xor1,   // Salida XOR  (a ⊕ b)
    output wire xnor1   // Salida XNOR ¬(a ⊕ b)
);

    // Asignación continua (lógica combinacional)
    assign and1  =   a & b;   // Alto si ambas entradas son 1
    assign nand1 = ~(a & b);  // Negación de AND
    assign or1   =   a | b;   // Alto si al menos una entrada es 1
    assign nor1  = ~(a | b);  // Negación de OR
    assign xor1  =   a ^ b;   // Alto si las entradas son diferentes
    assign xnor1 = ~(a ^ b);  // Alto si las entradas son iguales

endmodule