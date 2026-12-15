module control_leds (
    input  wire [3:0]  nota_actual,
    input  wire [11:0] reg_dac,
    output reg  [7:0]  leds_verdes,
    output reg  [7:0]  leds_azules
);

    // 1. 8 LEDs VERDES: Barra de altura según la nota musical (Do5 a Re6)
    always @(*) begin
        case (nota_actual)
            4'd0:    leds_verdes = 8'b00000000; // Silencio: todos apagados
            4'd1:    leds_verdes = 8'b00000001; // Do5 (1 LED)
            4'd2:    leds_verdes = 8'b00000011; // Re5 (2 LEDs)
            4'd3:    leds_verdes = 8'b00000111; // Mi5 (3 LEDs)
            4'd4,
            4'd5:    leds_verdes = 8'b00001111; // Fa5 / Fa#5 (4 LEDs)
            4'd6:    leds_verdes = 8'b00011111; // Sol5 (5 LEDs)
            4'd7:    leds_verdes = 8'b00111111; // La5 (6 LEDs)
            4'd8:    leds_verdes = 8'b01111111; // Si5 (7 LEDs)
            4'd9,
            4'd10:   leds_verdes = 8'b11111111; // Do6 / Re6 (8 LEDs)
            default: leds_verdes = 8'b00000000;
        endcase
    end

    // 2. 8 LEDs AZULES: Vúmetro según el voltaje de salida del DAC (reg_dac)
    // Como el silencio es 2048, medimos qué tanto se aleja del centro o su nivel total
    always @(*) begin
        if (nota_actual == 4'd0) begin
            leds_azules = 8'b00000000; // Apagados en silencio
        end else if (reg_dac >= 12'd3600) begin
            leds_azules = 8'b11111111;
        end else if (reg_dac >= 12'd3100) begin
            leds_azules = 8'b01111111;
        end else if (reg_dac >= 12'd2600) begin
            leds_azules = 8'b00111111;
        end else if (reg_dac >= 12'd2100) begin
            leds_azules = 8'b00011111;
        end else if (reg_dac >= 12'd1600) begin
            leds_azules = 8'b00001111;
        end else if (reg_dac >= 12'd1100) begin
            leds_azules = 8'b00000111;
        end else if (reg_dac >= 12'd600) begin
            leds_azules = 8'b00000011;
        end else begin
            leds_azules = 8'b00000001;
        end
    end

endmodule