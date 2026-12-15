module controlador_hdmi (
    input  wire        clk_27m,       // Reloj de 27 MHz (Pin 52)
    input  wire [2:0]  sel_imagen,    // Selector de imagen (0 a 3)
    output wire        tmds_clk_p,
    output wire        tmds_clk_n,
    output wire [2:0]  tmds_data_p,
    output wire [2:0]  tmds_data_n
);

    // Ajusta estos dos valores según el tamaño real de tus archivos .mi
    localparam IMG_W = 64;
    localparam IMG_H = 64;

    // 1. Generación de relojes de video (25.2 MHz píxel y 126 MHz serializador 5x)
    // Usando PLL interno de Gowin (rPLL) configurado de 27 MHz -> 126 MHz y CLKDIV /5 -> 25.2 MHz
    wire clk_serial;
    wire clk_pixel;
    wire pll_lock;

    rPLL #(
        .FCLKIN("27"),
        .IDIV_SEL(2),      // 27 / 3 = 9 MHz
        .FBDIV_SEL(13),    // 9 * 14 = 126 MHz
        .ODIV_SEL(4)
    ) u_pll_hdmi (
        .CLKOUT(clk_serial),
        .LOCK(pll_lock),
        .CLKIN(clk_27m),
        .RESET(1'b0),
        .RESET_P(1'b0),
        .CLKFB(1'b0),
        .FBDSEL(6'd0),
        .IDSEL(6'd0),
        .ODSEL(6'd0),
        .PSDA(4'd0),
        .DUTYDA(4'd0),
        .FDLY(4'd0)
    );

    CLKDIV #(.DIV_MODE("5")) u_div_pixel (
        .CLKOUT(clk_pixel),
        .HCLKIN(clk_serial),
        .RESETN(pll_lock),
        .CALIB(1'b1)
    );

    // 2. Contadores de sincronización VGA/HDMI 640x480 @ 60Hz
    reg [9:0] h_cnt = 10'd0;
    reg [9:0] v_cnt = 10'd0;

    always @(posedge clk_pixel) begin
        if (h_cnt == 10'd799) begin
            h_cnt <= 10'd0;
            if (v_cnt == 10'd524)
                v_cnt <= 10'd0;
            else
                v_cnt <= v_cnt + 10'd1;
        end else begin
            h_cnt <= h_cnt + 10'd1;
        end
    end

    wire hsync = (h_cnt >= 10'd656) && (h_cnt < 10'd752);
    wire vsync = (v_cnt >= 10'd490) && (v_cnt < 10'd492);
    wire de    = (h_cnt < 10'd640)  && (v_cnt < 10'd480);

    // 3. Centrado de la imagen en pantalla (640x480)
    localparam X_START = (640 - IMG_W) / 2;
    localparam Y_START = (480 - IMG_H) / 2;

    wire en_zona_img = (h_cnt >= X_START) && (h_cnt < X_START + IMG_W) &&
                       (v_cnt >= Y_START) && (v_cnt < Y_START + IMG_H);

    wire [9:0] img_x = h_cnt - X_START;
    wire [9:0] img_y = v_cnt - Y_START;
    wire [15:0] dir_pixel = (img_y * IMG_W) + img_x;

    // 4. Instanciación de tus 4 memorias ROM (.mi)
    wire [15:0] pixel_rom1, pixel_rom2, pixel_rom3, pixel_rom4, pixel_rom5;

    rom_imagen1 u_rom1 (.dout(pixel_rom1), .clk(clk_pixel), .oce(1'b1), .ce(1'b1), .reset(1'b0), .ad(dir_pixel[11:0]));
    rom_imagen2 u_rom2 (.dout(pixel_rom2), .clk(clk_pixel), .oce(1'b1), .ce(1'b1), .reset(1'b0), .ad(dir_pixel[11:0]));
    rom_imagen3 u_rom3 (.dout(pixel_rom3), .clk(clk_pixel), .oce(1'b1), .ce(1'b1), .reset(1'b0), .ad(dir_pixel[11:0]));
    rom_imagen4 u_rom4 (.dout(pixel_rom4), .clk(clk_pixel), .oce(1'b1), .ce(1'b1), .reset(1'b0), .ad(dir_pixel[11:0]));
    rom_imagen5 u_rom5 (.dout(pixel_rom5), .clk(clk_pixel), .oce(1'b1), .ce(1'b1), .reset(1'b0), .ad(dir_pixel[11:0]));

    reg [15:0] pixel_sel;
    always @(*) begin
        case (sel_imagen)
            3'd0:    pixel_sel = pixel_rom1;
            3'd1:    pixel_sel = pixel_rom2;
            3'd2:    pixel_sel = pixel_rom3;
            3'd3:    pixel_sel = pixel_rom4;
            3'd4:    pixel_sel = pixel_rom5;
            default: pixel_sel = pixel_rom1;
        endcase
    end

    // Conversión de RGB565 (16 bits) a RGB888 (24 bits) para HDMI
    // Fondo blanco (24'hFFFFFF) fuera del cuadro de la imagen
    wire [7:0] r_8 = en_zona_img ? {pixel_sel[15:11], pixel_sel[15:13]} : 8'hFF;
    wire [7:0] g_8 = en_zona_img ? {pixel_sel[10:5],  pixel_sel[10:9]}  : 8'hFF;
    wire [7:0] b_8 = en_zona_img ? {pixel_sel[4:0],   pixel_sel[4:2]}   : 8'hFF;

    // 5. Codificadores TMDS (RGB + Sincronización) y Serializadores OSER10
    wire [9:0] tmds_red, tmds_green, tmds_blue;

    codificador_tmds u_enc_b (.clk(clk_pixel), .din(b_8), .c0(hsync), .c1(vsync), .de(de), .dout(tmds_blue));
    codificador_tmds u_enc_g (.clk(clk_pixel), .din(g_8), .c0(1'b0),  .c1(1'b0),  .de(de), .dout(tmds_green));
    codificador_tmds u_enc_r (.clk(clk_pixel), .din(r_8), .c0(1'b0),  .c1(1'b0),  .de(de), .dout(tmds_red));

    wire ser_b, ser_g, ser_r, ser_clk;

    OSER10 #(.GSREN("false"), .LSREN("true")) u_ser_b (.Q(ser_b), .D0(tmds_blue[0]), .D1(tmds_blue[1]), .D2(tmds_blue[2]), .D3(tmds_blue[3]), .D4(tmds_blue[4]), .D5(tmds_blue[5]), .D6(tmds_blue[6]), .D7(tmds_blue[7]), .D8(tmds_blue[8]), .D9(tmds_blue[9]), .PCLK(clk_pixel), .FCLK(clk_serial), .RESET(~pll_lock));
    OSER10 #(.GSREN("false"), .LSREN("true")) u_ser_g (.Q(ser_g), .D0(tmds_green[0]),.D1(tmds_green[1]),.D2(tmds_green[2]),.D3(tmds_green[3]),.D4(tmds_green[4]),.D5(tmds_green[5]),.D6(tmds_green[6]),.D7(tmds_green[7]),.D8(tmds_green[8]),.D9(tmds_green[9]),.PCLK(clk_pixel), .FCLK(clk_serial), .RESET(~pll_lock));
    OSER10 #(.GSREN("false"), .LSREN("true")) u_ser_r (.Q(ser_r), .D0(tmds_red[0]),  .D1(tmds_red[1]),  .D2(tmds_red[2]),  .D3(tmds_red[3]),  .D4(tmds_red[4]),  .D5(tmds_red[5]),  .D6(tmds_red[6]),  .D7(tmds_red[7]),  .D8(tmds_red[8]),  .D9(tmds_red[9]),  .PCLK(clk_pixel), .FCLK(clk_serial), .RESET(~pll_lock));
    OSER10 #(.GSREN("false"), .LSREN("true")) u_ser_c (.Q(ser_clk), .D0(1'b1), .D1(1'b1), .D2(1'b1), .D3(1'b1), .D4(1'b1), .D5(1'b0), .D6(1'b0), .D7(1'b0), .D8(1'b0), .D9(1'b0), .PCLK(clk_pixel), .FCLK(clk_serial), .RESET(~pll_lock));

       
    // Buffers diferenciales ELVDS de salida hacia el puerto HDMI (Tang Nano 9K)
    ELVDS_OBUF u_obuf_b (.O(tmds_data_p[0]), .OB(tmds_data_n[0]), .I(ser_b));
    ELVDS_OBUF u_obuf_g (.O(tmds_data_p[1]), .OB(tmds_data_n[1]), .I(ser_g));
    ELVDS_OBUF u_obuf_r (.O(tmds_data_p[2]), .OB(tmds_data_n[2]), .I(ser_r));
    ELVDS_OBUF u_obuf_c (.O(tmds_clk_p),     .OB(tmds_clk_n),     .I(ser_clk));
endmodule