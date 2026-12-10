module generador_onda (
    input  wire        clk,
    input  wire [3:0]  nota_actual,
    output reg  [11:0] reg_dac = 12'd2048
);

    reg [15:0] div_tono;
    always @(*) begin
        case (nota_actual)
            4'd1:  div_tono = 16'd3225; // Do5
            4'd2:  div_tono = 16'd2873; // Re5
            4'd3:  div_tono = 16'd2560; // Mi5
            4'd4:  div_tono = 16'd2416; // Fa5
            4'd5:  div_tono = 16'd2280; // Fa#5
            4'd6:  div_tono = 16'd2152; // Sol5
            4'd7:  div_tono = 16'd1918; // La5
            4'd8:  div_tono = 16'd1708; // Si5
            4'd9:  div_tono = 16'd1612; // Do6
            4'd10: div_tono = 16'd1437; // Re6
            default: div_tono = 16'd0;  // Silencio
        endcase
    end

    reg [15:0] cont_onda = 16'd0;
    reg [3:0]  ind_onda  = 4'd0;

    always @(posedge clk) begin
        if (div_tono == 16'd0) begin
            cont_onda <= 16'd0;
            ind_onda  <= 4'd0;
        end else if (cont_onda >= div_tono - 1) begin
            cont_onda <= 16'd0;
            ind_onda  <= ind_onda + 4'd1;
        end else begin
            cont_onda <= cont_onda + 16'd1;
        end
    end

    reg [11:0] muestra_seno;
    always @(*) begin
        if (div_tono == 16'd0) begin
            muestra_seno = 12'd2048;
        end else begin
            case (ind_onda)
                4'd0:  muestra_seno = 12'd2048;
                4'd1:  muestra_seno = 12'd2831;
                4'd2:  muestra_seno = 12'd3495;
                4'd3:  muestra_seno = 12'd3939;
                4'd4:  muestra_seno = 12'd4095;
                4'd5:  muestra_seno = 12'd3939;
                4'd6:  muestra_seno = 12'd3495;
                4'd7:  muestra_seno = 12'd2831;
                4'd8:  muestra_seno = 12'd2048;
                4'd9:  muestra_seno = 12'd1264;
                4'd10: muestra_seno = 12'd600;
                4'd11: muestra_seno = 12'd156;
                4'd12: muestra_seno = 12'd0;
                4'd13: muestra_seno = 12'd156;
                4'd14: muestra_seno = 12'd600;
                4'd15: muestra_seno = 12'd1264;
            endcase
        end
    end

    // Registro hacia el DAC
    always @(posedge clk) begin
        reg_dac <= muestra_seno;
    end

endmodule