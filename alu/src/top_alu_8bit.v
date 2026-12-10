module top_alu_8bit (
    input  wire       clk_27m,      // Pin 52 (Reloj 27 MHz Tang Nano 9K)
    input  wire       btn_rst_n,    // Botón S2 integrado (Pin 4, activo en bajo)
    input  wire       btn_op_n,     // Botón S1 integrado (Pin 3, activo en bajo)

    input  wire [7:0] dip_sw_a,     // DIP Switch 1 -> Operando A
    input  wire [7:0] dip_sw_b,     // DIP Switch 2 -> Operando B

    output wire [7:0] leds_result,  // 8 LEDs verdes -> Resultado
    output wire [3:0] leds_flags    // 4 LEDs azules -> {zero, carry, overflow, negative}
);

    // 1. Divisor lento para antirrebote firme (~12 Hz -> cada ~80 ms)
    reg [20:0] cnt_div;
    wire clk_slow = cnt_div[20];

    always @(posedge clk_27m or negedge btn_rst_n) begin
        if (!btn_rst_n) cnt_div <= 21'd0;
        else            cnt_div <= cnt_div + 1'b1;
    end

    // 2. Sincronizador y detector de pulsación limpia para S1 (activo en bajo: 1 -> 0)
    reg [1:0] btn_sync;
    wire pulse_op = (btn_sync == 2'b10);

    always @(posedge clk_slow or negedge btn_rst_n) begin
        if (!btn_rst_n)
            btn_sync <= 2'b11;
        else
            btn_sync <= {btn_sync[0], btn_op_n};
    end

    // 3. Selector de operación (arranca siempre en 0000 = SUMA)
    reg [3:0] reg_op = 4'b0000;

    always @(posedge clk_slow or negedge btn_rst_n) begin
        if (!btn_rst_n) begin
            reg_op <= 4'b0000;
        end else if (pulse_op) begin
            if (reg_op == 4'b1000)
                reg_op <= 4'b0000;
            else
                reg_op <= reg_op + 1'b1;
        end
    end

    // 4. Instancia de tu ALU de 8 bits
    wire zero, carry, overflow, negative;

    alu_8bit u_alu (
        .A        (dip_sw_a),
        .B        (dip_sw_b),
        .alu_op   (reg_op),
        .result   (leds_result),
        .zero     (zero),
        .carry    (carry),
        .overflow (overflow),
        .negative (negative)
    );

    assign leds_flags = {zero, carry, overflow, negative};

endmodule