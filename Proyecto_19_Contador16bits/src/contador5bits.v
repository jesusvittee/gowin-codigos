

module contador16bits (
    input wire clk,       // Reloj
    input wire rst,       // Reset
    output reg [15:0] count // Salida de 4 bits
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 16'b0000; // Reiniciar el contador a 0
        end else begin
            count <= count + 1; // Incrementar el contador
        end
    end
endmodule