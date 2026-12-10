// Módulo: sumatoria (Sumador Completo / Full Adder de 1 bit)
// Descripción: Suma dos bits de entrada (ai, bi) más un acarreo de entrada (ci).
module sumatoria(
    input  wire ci,   // Acarreo de entrada (Carry-In)
    input  wire ai,   // Primer bit operando
    input  wire bi,   // Segundo bit operando
    output wire si,   // Bit resultado de la suma
    output wire ci1   // Acarreo de salida (Carry-Out)
);

    // Asignación continua (lógica combinacional)
    assign si  = (~ci & ~ai & bi) | (~ci & ai & ~bi) | (ci & ~ai & ~bi) | (ci & ai & bi);  // Suma: ai ⊕ bi ⊕ ci
    assign ci1 = (ci & bi) | (ci & ai) | (ai & bi);                                        // Acarreo: alto si al menos dos entradas son 1

endmodule