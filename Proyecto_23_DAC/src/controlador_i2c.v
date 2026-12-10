module controlador_i2c (
    input  wire        clk,
    input  wire [11:0] reg_dac,
    inout  wire        sda,
    output wire        scl
);

    localparam [7:0] DIR_MCP4725_W = 8'hC0;

    reg [3:0] cont_reloj_i2c = 4'd0;
    wire      pulso_i2c      = (cont_reloj_i2c == 4'd8);

    always @(posedge clk) begin
        if (pulso_i2c) cont_reloj_i2c <= 4'd0;
        else           cont_reloj_i2c <= cont_reloj_i2c + 4'd1;
    end

    reg [1:0]  fase        = 2'd0;
    reg [5:0]  paso        = 6'd0;
    reg [26:0] dato_despl  = 27'd0;
    reg        scl_sal     = 1'b1;
    reg        sda_sal     = 1'b1;

    assign scl = scl_sal;
    assign sda = sda_sal ? 1'bz : 1'b0;

    always @(posedge clk) begin
        if (pulso_i2c) begin
            fase <= fase + 2'd1;

            if (paso == 6'd0) begin
                case (fase)
                    2'd0: begin scl_sal <= 1'b1; sda_sal <= 1'b1; end
                    2'd1: begin scl_sal <= 1'b1; sda_sal <= 1'b0; end // START
                    2'd2: begin scl_sal <= 1'b0; sda_sal <= 1'b0; end
                    2'd3: begin
                        scl_sal <= 1'b0;
                        dato_despl <= {
                            DIR_MCP4725_W, 1'b1,
                            4'b0000, reg_dac[11:8], 1'b1,
                            reg_dac[7:0], 1'b1
                        };
                        paso <= 6'd1;
                    end
                endcase
            end else if (paso <= 6'd27) begin
                case (fase)
                    2'd0: begin scl_sal <= 1'b0; sda_sal <= dato_despl[26]; end
                    2'd1: begin scl_sal <= 1'b1; end
                    2'd2: begin scl_sal <= 1'b1; end
                    2'd3: begin
                        scl_sal    <= 1'b0;
                        dato_despl <= {dato_despl[25:0], 1'b1};
                        paso       <= paso + 6'd1;
                    end
                endcase
            end else begin
                case (fase)
                    2'd0: begin scl_sal <= 1'b0; sda_sal <= 1'b0; end
                    2'd1: begin scl_sal <= 1'b1; sda_sal <= 1'b0; end
                    2'd2: begin scl_sal <= 1'b1; sda_sal <= 1'b1; end // STOP
                    2'd3: begin scl_sal <= 1'b1; sda_sal <= 1'b1; paso <= 6'd0; end
                endcase
            end
        end
    end

endmodule