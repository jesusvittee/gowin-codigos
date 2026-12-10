module navidad_dac (
    input  wire clk,        // Pin 52 (27 MHz)
    input  wire btn_song1,  // Pin 3 (Botón S1 - activo en bajo)
    input  wire btn_song2,  // Pin 4 (Botón S2 - activo en bajo)
    inout  wire sda,        // Pin 25 (SDA del MCP4725)
    output wire scl         // Pin 27 (SCL del MCP4725)
);

    // =========================================================================
    // 1. SELECTOR DE CANCIÓN (0 = Jingle Bells, 1 = We Wish You a Merry Christmas)
    // =========================================================================
    reg song_sel = 1'b0;
    always @(posedge clk) begin
        if (!btn_song1)      song_sel <= 1'b0;
        else if (!btn_song2) song_sel <= 1'b1;
    end

    // =========================================================================
    // 2. MEMORIA ROM DE PARTITURA ({nota[3:0], duracion[3:0]})
    // =========================================================================
    reg [6:0] rom_addr = 7'd0;
    reg [7:0] rom_data;

    // Codificación de notas:
    // 0=Silencio, 1=Do5, 2=Re5, 3=Mi5, 4=Fa5, 5=Fa#5, 6=Sol5, 7=La5, 8=Si5, 9=Do6, 10=Re6
    always @(*) begin
        if (song_sel == 1'b0) begin
            // --- CANCIÓN 1: JINGLE BELLS ---
            case (rom_addr)
                // Mi Mi Mi (pausa)
                7'd0:  rom_data = {4'd3, 4'd3};
                7'd1:  rom_data = {4'd0, 4'd1};
                7'd2:  rom_data = {4'd3, 4'd3};
                7'd3:  rom_data = {4'd0, 4'd1};
                7'd4:  rom_data = {4'd3, 4'd6};
                7'd5:  rom_data = {4'd0, 4'd2};
                // Mi Mi Mi (pausa)
                7'd6:  rom_data = {4'd3, 4'd3};
                7'd7:  rom_data = {4'd0, 4'd1};
                7'd8:  rom_data = {4'd3, 4'd3};
                7'd9:  rom_data = {4'd0, 4'd1};
                7'd10: rom_data = {4'd3, 4'd6};
                7'd11: rom_data = {4'd0, 4'd2};
                // Mi Sol Do Re Mi
                7'd12: rom_data = {4'd3, 4'd4};
                7'd13: rom_data = {4'd6, 4'd4};
                7'd14: rom_data = {4'd1, 4'd6};
                7'd15: rom_data = {4'd2, 4'd2};
                7'd16: rom_data = {4'd3, 4'd12};
                7'd17: rom_data = {4'd0, 4'd4};
                // Fa Fa Fa Fa
                7'd18: rom_data = {4'd4, 4'd3};
                7'd19: rom_data = {4'd0, 4'd1};
                7'd20: rom_data = {4'd4, 4'd3};
                7'd21: rom_data = {4'd0, 4'd1};
                7'd22: rom_data = {4'd4, 4'd5};
                7'd23: rom_data = {4'd0, 4'd1};
                7'd24: rom_data = {4'd4, 4'd2};
                // Fa Mi Mi Mi
                7'd25: rom_data = {4'd4, 4'd3};
                7'd26: rom_data = {4'd0, 4'd1};
                7'd27: rom_data = {4'd3, 4'd3};
                7'd28: rom_data = {4'd0, 4'd1};
                7'd29: rom_data = {4'd3, 4'd3};
                7'd30: rom_data = {4'd0, 4'd1};
                7'd31: rom_data = {4'd3, 4'd2};
                7'd32: rom_data = {4'd0, 4'd1};
                7'd33: rom_data = {4'd3, 4'd2};
                // Sol Sol Fa Re Do
                7'd34: rom_data = {4'd6, 4'd3};
                7'd35: rom_data = {4'd0, 4'd1};
                7'd36: rom_data = {4'd6, 4'd4};
                7'd37: rom_data = {4'd4, 4'd4};
                7'd38: rom_data = {4'd2, 4'd4};
                7'd39: rom_data = {4'd1, 4'd12};
                7'd40: rom_data = {4'd0, 4'd8};
                default: rom_data = 8'hFF; // Fin de canción (reinicia)
            endcase
        end else begin
            // --- CANCIÓN 2: WE WISH YOU A MERRY CHRISTMAS ---
            case (rom_addr)
                // Re Sol Sol La Sol Fa# Mi Mi
                7'd0:  rom_data = {4'd2, 4'd4};
                7'd1:  rom_data = {4'd6, 4'd4};
                7'd2:  rom_data = {4'd6, 4'd2};
                7'd3:  rom_data = {4'd7, 4'd2};
                7'd4:  rom_data = {4'd6, 4'd2};
                7'd5:  rom_data = {4'd5, 4'd2};
                7'd6:  rom_data = {4'd3, 4'd3};
                7'd7:  rom_data = {4'd0, 4'd1};
                7'd8:  rom_data = {4'd3, 4'd4};
                // Mi La La Si La Sol Fa# Re
                7'd9:  rom_data = {4'd3, 4'd4};
                7'd10: rom_data = {4'd7, 4'd4};
                7'd11: rom_data = {4'd7, 4'd2};
                7'd12: rom_data = {4'd8, 4'd2};
                7'd13: rom_data = {4'd7, 4'd2};
                7'd14: rom_data = {4'd6, 4'd2};
                7'd15: rom_data = {4'd5, 4'd4};
                7'd16: rom_data = {4'd2, 4'd4};
                // Re Si Si Do6 Si La Sol Mi
                7'd17: rom_data = {4'd2, 4'd4};
                7'd18: rom_data = {4'd8, 4'd4};
                7'd19: rom_data = {4'd8, 4'd2};
                7'd20: rom_data = {4'd9, 4'd2};
                7'd21: rom_data = {4'd8, 4'd2};
                7'd22: rom_data = {4'd7, 4'd2};
                7'd23: rom_data = {4'd6, 4'd4};
                7'd24: rom_data = {4'd3, 4'd4};
                // Re Re Mi La Fa# Sol
                7'd25: rom_data = {4'd2, 4'd2};
                7'd26: rom_data = {4'd2, 4'd2};
                7'd27: rom_data = {4'd3, 4'd4};
                7'd28: rom_data = {4'd7, 4'd4};
                7'd29: rom_data = {4'd5, 4'd4};
                7'd30: rom_data = {4'd6, 4'd12};
                7'd31: rom_data = {4'd0, 4'd8};
                default: rom_data = 8'hFF; // Fin de canción (reinicia)
            endcase
        end
    end

    // =========================================================================
    // 3. SECUENCIADOR DE TIEMPO (Controla duración de cada nota)
    // =========================================================================
    // Unidad base: ~110 ms -> 27,000,000 * 0.11 = 2,970,000 ciclos
    localparam integer TEMPO_UNIT = 2_970_000;
    reg [25:0] tempo_cnt = 26'd0;
    reg [3:0]  dur_cnt   = 4'd0;
    reg        prev_song = 1'b0;

    wire [3:0] current_note = rom_data[7:4];
    wire [3:0] current_dur  = rom_data[3:0];

    always @(posedge clk) begin
        prev_song <= song_sel;
        if (prev_song != song_sel) begin
            rom_addr  <= 7'd0;
            tempo_cnt <= 26'd0;
            dur_cnt   <= 4'd0;
        end else if (rom_data == 8'hFF) begin
            rom_addr  <= 7'd0;
            tempo_cnt <= 26'd0;
            dur_cnt   <= 4'd0;
        end else begin
            if (tempo_cnt >= TEMPO_UNIT - 1) begin
                tempo_cnt <= 26'd0;
                if (dur_cnt >= current_dur - 1) begin
                    dur_cnt  <= 4'd0;
                    rom_addr <= rom_addr + 7'd1;
                end else begin
                    dur_cnt <= dur_cnt + 4'd1;
                end
            end else begin
                tempo_cnt <= tempo_cnt + 26'd1;
            end
        end
    end

    // =========================================================================
    // 4. GENERADOR DE FORMA DE ONDA (16 muestras por ciclo de nota)
    // =========================================================================
    // Divisor = 27,000,000 / (16 * Frecuencia_Nota)
    reg [15:0] tone_div;
    always @(*) begin
        case (current_note)
            4'd1:  tone_div = 16'd3225; // Do5  (523.25 Hz)
            4'd2:  tone_div = 16'd2873; // Re5  (587.33 Hz)
            4'd3:  tone_div = 16'd2560; // Mi5  (659.25 Hz)
            4'd4:  tone_div = 16'd2416; // Fa5  (698.46 Hz)
            4'd5:  tone_div = 16'd2280; // Fa#5 (739.99 Hz)
            4'd6:  tone_div = 16'd2152; // Sol5 (783.99 Hz)
            4'd7:  tone_div = 16'd1918; // La5  (880.00 Hz)
            4'd8:  tone_div = 16'd1708; // Si5  (987.77 Hz)
            4'd9:  tone_div = 16'd1612; // Do6  (1046.50 Hz)
            4'd10: tone_div = 16'd1437; // Re6  (1174.66 Hz)
            default: tone_div = 16'd0;  // Silencio
        endcase
    end

    reg [15:0] wave_cnt = 16'd0;
    reg [3:0]  wave_idx = 4'd0;

    always @(posedge clk) begin
        if (tone_div == 16'd0) begin
            wave_cnt <= 16'd0;
            wave_idx <= 4'd0;
        end else if (wave_cnt >= tone_div - 1) begin
            wave_cnt <= 16'd0;
            wave_idx <= wave_idx + 4'd1;
        end else begin
            wave_cnt <= wave_cnt + 16'd1;
        end
    end

    // Tabla de onda senoidal de 16 muestras (12 bits: 0 a 4095)
    reg [11:0] sine_sample;
    always @(*) begin
        if (tone_div == 16'd0) begin
            sine_sample = 12'd2048; // Punto medio (silencio sin clic)
        end else begin
            case (wave_idx)
                4'd0:  sine_sample = 12'd2048;
                4'd1:  sine_sample = 12'd2831;
                4'd2:  sine_sample = 12'd3495;
                4'd3:  sine_sample = 12'd3939;
                4'd4:  sine_sample = 12'd4095;
                4'd5:  sine_sample = 12'd3939;
                4'd6:  sine_sample = 12'd3495;
                4'd7:  sine_sample = 12'd2831;
                4'd8:  sine_sample = 12'd2048;
                4'd9:  sine_sample = 12'd1264;
                4'd10: sine_sample = 12'd600;
                4'd11: sine_sample = 12'd156;
                4'd12: sine_sample = 12'd0;
                4'd13: sine_sample = 12'd156;
                4'd14: sine_sample = 12'd600;
                4'd15: sine_sample = 12'd1264;
            endcase
        end
    end

    // =========================================================================
    // 5. REGISTRO HACIA EL DAC (Bloque explícito del diagrama)
    // =========================================================================
    reg [11:0] dac_reg = 12'd2048;
    always @(posedge clk) begin
        dac_reg <= sine_sample;
    end

    // =========================================================================
    // 6. CONTROLADOR MAESTRO I2C PARA MCP4725 (Fast Write Mode)
    // =========================================================================
    // Dirección I2C = 0x60 (7'b1100000) + Write (0) = 8'hC0
    // (Nota: Si tu placa usa 0x62, cambia 8'hC0 por 8'hC4)
    localparam [7:0] MCP4725_ADDR_W = 8'hC0;

    // Reloj I2C ~750 kHz (27 MHz / 36 = 750 kHz; cada cuarto de ciclo = 9 ticks)
    reg [3:0] i2c_clk_cnt = 4'd0;
    wire      i2c_tick    = (i2c_clk_cnt == 4'd8);

    always @(posedge clk) begin
        if (i2c_tick) i2c_clk_cnt <= 4'd0;
        else          i2c_clk_cnt <= i2c_clk_cnt + 4'd1;
    end

    reg [1:0]  phase      = 2'd0; // 0..3 fases por bit SCL
    reg [5:0]  step       = 6'd0; // 0=START, 1..27=3 bytes+ACK, 28=STOP
    reg [26:0] shift_data = 27'd0;
    reg        scl_out    = 1'b1;
    reg        sda_out    = 1'b1; // 1 = Alta impedancia (pull-up), 0 = GND

    // Open-drain para bus I2C real
    assign scl = scl_out;
    assign sda = sda_out ? 1'bz : 1'b0;

    always @(posedge clk) begin
        if (i2c_tick) begin
            phase <= phase + 2'd1;

            if (step == 6'd0) begin
                // Condición START y carga del registro DAC (Fast Write: 0000 + 12 bits)
                case (phase)
                    2'd0: begin scl_out <= 1'b1; sda_out <= 1'b1; end
                    2'd1: begin scl_out <= 1'b1; sda_out <= 1'b0; end // START
                    2'd2: begin scl_out <= 1'b0; sda_out <= 1'b0; end
                    2'd3: begin
                        scl_out <= 1'b0;
                        shift_data <= {
                            MCP4725_ADDR_W, 1'b1,              // Byte 1 + ACK
                            4'b0000, dac_reg[11:8], 1'b1,      // Byte 2 + ACK
                            dac_reg[7:0], 1'b1                 // Byte 3 + ACK
                        };
                        step <= 6'd1;
                    end
                endcase
            end else if (step <= 6'd27) begin
                // Envío de 27 bits (3 bytes + 3 bits ACK)
                case (phase)
                    2'd0: begin scl_out <= 1'b0; sda_out <= shift_data[26]; end
                    2'd1: begin scl_out <= 1'b1; end
                    2'd2: begin scl_out <= 1'b1; end
                    2'd3: begin
                        scl_out    <= 1'b0;
                        shift_data <= {shift_data[25:0], 1'b1};
                        step       <= step + 6'd1;
                    end
                endcase
            end else begin
                // Condición STOP y reinicio continuo de conversión
                case (phase)
                    2'd0: begin scl_out <= 1'b0; sda_out <= 1'b0; end
                    2'd1: begin scl_out <= 1'b1; sda_out <= 1'b0; end
                    2'd2: begin scl_out <= 1'b1; sda_out <= 1'b1; end // STOP
                    2'd3: begin scl_out <= 1'b1; sda_out <= 1'b1; step <= 6'd0; end
                endcase
            end
        end
    end

endmodule