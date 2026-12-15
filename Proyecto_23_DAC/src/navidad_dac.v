module navidad_dac (
    input  wire       clk,          // Pin 52 (27 MHz)
    input  wire       btn_song1,    // Pin 3 (Botón S1)
    input  wire       btn_song2,    // Pin 4 (Botón S2)
    inout  wire       sda,          // Pin 25 (SDA del MCP4725)
    output wire       scl,          // Pin 27 (SCL del MCP4725)
    output wire [7:0] leds_memoria, // 8 LEDs de salida ROM
    output wire       tmds_clk_p,   // HDMI Clock +
    output wire       tmds_clk_n,   // HDMI Clock -
    output wire [2:0] tmds_data_p,  // HDMI Data +
    output wire [2:0] tmds_data_n   // HDMI Data -
);

    wire        c_sel_cancion;
    wire [6:0]  c_dir_rom;
    wire [7:0]  c_dato_rom;
    wire [3:0]  c_nota_actual;
    wire [11:0] c_reg_dac;
    wire        c_pulso_lento;

    // 0. Divisor de frecuencia obligatorio visto en clase
    clkdiv u_div_clase (
        .clk    (clk),
        .clr    (1'b0),
        .clk020 (c_pulso_lento)
    );

    // Salida de memoria hacia los 8 LEDs físicos
    assign leds_memoria = c_dato_rom;

    // 1. Selector de canción (S1 / S2)
    selector_cancion u_selector (
        .clk          (clk),
        .btn_cancion1 (btn_song1),
        .btn_cancion2 (btn_song2),
        .sel_cancion  (c_sel_cancion)
    );

    // 2. Memoria ROM de partitura (8 bits: {nota[3:0], duracion[3:0]})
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

    // 4. Generador de onda senoidal (16 muestras, 12 bits)
    generador_onda u_generador (
        .clk         (clk),
        .nota_actual (c_nota_actual),
        .reg_dac     (c_reg_dac)
    );

    // 5. Controlador maestro I2C hacia DAC MCP4725
    controlador_i2c u_i2c (
        .clk     (clk),
        .reg_dac (c_reg_dac),
        .sda     (sda),
        .scl     (scl)
    );

    // 6. Controlador HDMI (640x480 @ 60Hz con sprites ROM 64x64)
    controlador_hdmi u_hdmi (
        .clk_27m     (clk),
        .sel_imagen  (c_dir_rom[4:2]),
        .tmds_clk_p  (tmds_clk_p),
        .tmds_clk_n  (tmds_clk_n),
        .tmds_data_p (tmds_data_p),
        .tmds_data_n (tmds_data_n)
    );

endmodule