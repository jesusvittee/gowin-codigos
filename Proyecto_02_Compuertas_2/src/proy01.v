// Módulo: compuerta
// Descripción: Implementa una compuerta Buffer (seguidor) y una compuerta NOT (inversor).
module compuerta(
    input  wire a,  // Entrada lógica
    output wire x,  // Salida Buffer (x = a)
    output wire y   // Salida NOT    (y = ¬a)
);

    // Asignación continua (lógica combinacional)
    assign x = a;   // Refleja el mismo valor de la entrada
    assign y = ~a;  // Invierte el valor lógico de la entrada

endmodule