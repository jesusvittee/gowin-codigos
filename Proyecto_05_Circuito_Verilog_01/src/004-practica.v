// Módulo: practica004
// Descripción: Calcula el complemento a 1 (inversión bit a bit) de una palabra de 8 bits.
module practica004(
    input  wire [7:0] palabra,  // Bus de entrada de 8 bits
    output wire [7:0] comp1     // Bus de salida con los bits invertidos (~palabra)
);

    // Asignación continua (lógica combinacional)
    assign comp1 = ~palabra;  // Invierte cada bit de la entrada de forma paralela

endmodule