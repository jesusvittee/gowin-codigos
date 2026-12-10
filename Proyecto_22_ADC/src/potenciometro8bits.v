module top_adc_leds (
    input  wire       clk,      // Reloj 27 MHz (Pin 52)
    input  wire       rst_n,    // Botón S1 reset activo bajo (Pin 4)
    output reg        scl,      // Reloj I2C (Pin 25)
    inout  wire       sda,      // Datos I2C bidireccional (Pin 26)
    output reg  [7:0] leds      // 8 LEDs externos: leds[0] = LSB (bit 0), leds[7] = MSB (bit 7)
);

    // Divisor de frecuencia para I2C (~100 kHz)
    localparam CLK_DIV = 68;
    reg [7:0] clk_cnt;
    reg       tick;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            clk_cnt <= 0;
            tick    <= 0;
        end else if (clk_cnt == CLK_DIV - 1) begin
            clk_cnt <= 0;
            tick    <= 1;
        end else begin
            clk_cnt <= clk_cnt + 1;
            tick    <= 0;
        end
    end

    // Control Open-Drain para SDA
    reg sda_out;
    reg sda_oe;
    assign sda = sda_oe ? sda_out : 1'bz;

    // Máquina de estados I2C
    localparam [3:0]
        ST_IDLE       = 0,
        ST_START      = 1,
        ST_WRITE_BYTE = 2,
        ST_GET_ACK    = 3,
        ST_READ_BYTE  = 4,
        ST_SEND_ACK   = 5,
        ST_STOP       = 6,
        ST_WAIT       = 7;

    reg [3:0]  state;
    reg [2:0]  phase;
    reg [3:0]  bit_idx;
    reg [7:0]  tx_byte;
    reg [7:0]  rx_byte;
    reg [3:0]  step;
    reg [15:0] adc_raw;
    reg [15:0] wait_cnt;
    reg        send_nack;
    reg [15:0] calc_temp;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= ST_IDLE;
            phase     <= 0;
            scl       <= 1;
            sda_out   <= 1;
            sda_oe    <= 1;
            step      <= 0;
            leds      <= 8'b00000000;
            adc_raw   <= 16'h0000;
            wait_cnt  <= 0;
            calc_temp <= 16'd0;
        end else if (tick) begin
            case (state)
                ST_IDLE: begin
                    scl     <= 1;
                    sda_out <= 1;
                    sda_oe  <= 1;
                    phase   <= 0;
                    state   <= ST_START;
                end

                ST_START: begin
                    case (phase)
                        0: begin sda_oe <= 1; sda_out <= 1; scl <= 1; phase <= 1; end
                        1: begin sda_out <= 0; phase <= 2; end
                        2: begin scl <= 0; phase <= 0; bit_idx <= 7;
                            case (step)
                                0: tx_byte <= 8'h90; // Addr 0x48 + Write
                                4: tx_byte <= 8'h90; // Addr 0x48 + Write
                                7: tx_byte <= 8'h91; // Addr 0x48 + Read
                                default: tx_byte <= 8'h90;
                            endcase
                            state <= ST_WRITE_BYTE;
                        end
                    endcase
                end

                ST_WRITE_BYTE: begin
                    sda_oe <= 1;
                    case (phase)
                        0: begin sda_out <= tx_byte[bit_idx]; phase <= 1; end
                        1: begin scl <= 1; phase <= 2; end
                        2: begin phase <= 3; end
                        3: begin
                            scl <= 0;
                            phase <= 0;
                            if (bit_idx == 0)
                                state <= ST_GET_ACK;
                            else
                                bit_idx <= bit_idx - 1;
                        end
                    endcase
                end

                ST_GET_ACK: begin
                    sda_oe <= 0;
                    case (phase)
                        0: begin phase <= 1; end
                        1: begin scl <= 1; phase <= 2; end
                        2: begin phase <= 3; end
                        3: begin
                            scl <= 0;
                            phase <= 0;
                            bit_idx <= 7;
                            case (step)
                                0: begin step <= 1; tx_byte <= 8'h01; state <= ST_WRITE_BYTE; end // Apuntar a Reg Config
                                1: begin step <= 2; tx_byte <= 8'hC3; state <= ST_WRITE_BYTE; end // Single-Shot, AIN0, ±4.096V
                                2: begin step <= 3; tx_byte <= 8'hE3; state <= ST_WRITE_BYTE; end // 860 SPS
                                3: begin step <= 4; state <= ST_STOP; end
                                4: begin step <= 5; tx_byte <= 8'h00; state <= ST_WRITE_BYTE; end // Apuntar a Reg Conversion
                                5: begin step <= 6; state <= ST_STOP; end
                                7: begin step <= 8; state <= ST_READ_BYTE; end
                                default: begin step <= 0; state <= ST_STOP; end
                            endcase
                        end
                    endcase
                end

                ST_READ_BYTE: begin
                    sda_oe <= 0;
                    case (phase)
                        0: begin phase <= 1; end
                        1: begin scl <= 1; rx_byte[bit_idx] <= sda; phase <= 2; end
                        2: begin phase <= 3; end
                        3: begin
                            scl <= 0;
                            phase <= 0;
                            if (bit_idx == 0) begin
                                if (step == 8) begin
                                    adc_raw[15:8] <= rx_byte;
                                    send_nack     <= 0;
                                    state         <= ST_SEND_ACK;
                                end else begin
                                    adc_raw[7:0]  <= rx_byte;
                                    send_nack     <= 1;
                                    state         <= ST_SEND_ACK;
                                end
                            end else begin
                                bit_idx <= bit_idx - 1;
                            end
                        end
                    endcase
                end

                ST_SEND_ACK: begin
                    sda_oe  <= 1;
                    sda_out <= send_nack;
                    case (phase)
                        0: begin phase <= 1; end
                        1: begin scl <= 1; phase <= 2; end
                        2: begin phase <= 3; end
                        3: begin
                            scl <= 0;
                            phase <= 0;
                            bit_idx <= 7;
                            if (step == 8) begin
                                step  <= 9;
                                state <= ST_READ_BYTE;
                            end else begin
                                step  <= 10;
                                state <= ST_STOP;
                            end
                        end
                    endcase
                end

                ST_STOP: begin
                    sda_oe <= 1;
                    case (phase)
                        0: begin sda_out <= 0; scl <= 0; phase <= 1; end
                        1: begin scl <= 1; phase <= 2; end
                        2: begin sda_out <= 1; phase <= 3; end
                        3: begin
                            phase <= 0;
                            if (step == 4) begin
                                wait_cnt <= 0;
                                state    <= ST_WAIT;
                            end else if (step == 6) begin
                                step  <= 7;
                                state <= ST_START;
                            end else if (step == 10) begin
                                // Salida directa en binario de 8 bits (0 a 255)
                                if (adc_raw[15]) begin
                                    leds <= 8'd0;
                                end else begin
                                    calc_temp = ({8'd0, adc_raw[14:7]} * 16'd5) >> 2;
                                    if (calc_temp > 16'd255)
                                        leds <= 8'd255;
                                    else
                                        leds <= calc_temp[7:0];
                                end

                                wait_cnt <= 0;
                                state    <= ST_WAIT;
                            end else begin
                                state <= ST_START;
                            end
                        end
                    endcase
                end

                ST_WAIT: begin
                    if (wait_cnt == 16'd2000) begin
                        if (step == 10)
                            step <= 0;
                        state <= ST_START;
                    end else begin
                        wait_cnt <= wait_cnt + 1;
                    end
                end
            endcase
        end
    end

endmodule