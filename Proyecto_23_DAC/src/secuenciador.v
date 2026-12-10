module secuenciador (
    input  wire       clk,
    input  wire       sel_cancion,
    input  wire [7:0] dato_rom,
    output reg  [6:0] dir_rom = 7'd0,
    output wire [3:0] nota_actual
);

    localparam integer UNIDAD_TEMPO = 2_970_000;
    reg [25:0] cont_tempo   = 26'd0;
    reg [3:0]  cont_dur     = 4'd0;
    reg        cancion_ant  = 1'b0;

    assign nota_actual       = dato_rom[7:4];
    wire [3:0] duracion_act  = dato_rom[3:0];

    always @(posedge clk) begin
        cancion_ant <= sel_cancion;
        if (cancion_ant != sel_cancion) begin
            dir_rom    <= 7'd0;
            cont_tempo <= 26'd0;
            cont_dur   <= 4'd0;
        end else if (dato_rom == 8'hFF) begin
            dir_rom    <= 7'd0;
            cont_tempo <= 26'd0;
            cont_dur   <= 4'd0;
        end else begin
            if (cont_tempo >= UNIDAD_TEMPO - 1) begin
                cont_tempo <= 26'd0;
                if (cont_dur >= duracion_act - 1) begin
                    cont_dur <= 4'd0;
                    dir_rom  <= dir_rom + 7'd1;
                end else begin
                    cont_dur <= cont_dur + 4'd1;
                end
            end else begin
                cont_tempo <= cont_tempo + 26'd1;
            end
        end
    end

endmodule