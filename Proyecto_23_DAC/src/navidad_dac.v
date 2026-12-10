module navidad_dac (
    input  wire clk,        // Pin 52 (27 MHz)
    input  wire btn_song1,  // Pin 3 (Botón S1)
    input  wire btn_song2,  // Pin 4 (Botón S2)
    inout  wire sda,        // Pin 25 (SDA del MCP4725)
    output wire scl         // Pin 27 (SCL del MCP4725)
);

    wire        c_sel_cancion;
    wire [6:0]  c_dir_rom;
    wire [7:0]  c_dato_rom;
    wire [3:0]  c_nota_actual;
    wire [11:0] c_reg_dac;

    // 1. Selector de canción
    selector_cancion u_selector (
        .clk          (clk),
        .btn_cancion1 (btn_song1),
        .btn_cancion2 (btn_song2),
        .sel_cancion  (c_sel_cancion)
    );

    // 2. Memoria ROM de partitura
    memoria_partitura u_memoria (
        .sel_cancion (c_sel_cancion),
        .dir_rom     (c_dir_rom),
        .dato_rom    (c_dato_rom)
    );

    // 3. Secuenciador de tiempo
    secuenciador u_secuenciador (
        .clk         (clk),
        .sel_cancion (c_sel_cancion),
        .dato_rom    (c_dato_rom),
        .dir_rom     (c_dir_rom),
        .nota_actual (c_nota_actual)
    );

    // 4. Generador de forma de onda y registro DAC
    generador_onda u_generador (
        .clk         (clk),
        .nota_actual (c_nota_actual),
        .reg_dac     (c_reg_dac)
    );

    // 5. Controlador Maestro I2C
    controlador_i2c u_i2c (
        .clk     (clk),
        .reg_dac (c_reg_dac),
        .sda     (sda),
        .scl     (scl)
    );

endmodule