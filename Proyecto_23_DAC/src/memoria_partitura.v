module memoria_partitura (
    input  wire       sel_cancion,
    input  wire [6:0] dir_rom,
    output reg  [7:0] dato_rom
);

    // Codificación: {nota[3:0], duracion[3:0]}
    // 0=Silencio, 1=Do5, 2=Re5, 3=Mi5, 4=Fa5, 5=Fa#5, 6=Sol5, 7=La5, 8=Si5, 9=Do6, 10=Re6
    always @(*) begin
        if (sel_cancion == 1'b0) begin
            // --- CANCIÓN 1: JINGLE BELLS ---
            case (dir_rom)
                7'd0:  dato_rom = {4'd3, 4'd3};
                7'd1:  dato_rom = {4'd0, 4'd1};
                7'd2:  dato_rom = {4'd3, 4'd3};
                7'd3:  dato_rom = {4'd0, 4'd1};
                7'd4:  dato_rom = {4'd3, 4'd6};
                7'd5:  dato_rom = {4'd0, 4'd2};
                7'd6:  dato_rom = {4'd3, 4'd3};
                7'd7:  dato_rom = {4'd0, 4'd1};
                7'd8:  dato_rom = {4'd3, 4'd3};
                7'd9:  dato_rom = {4'd0, 4'd1};
                7'd10: dato_rom = {4'd3, 4'd6};
                7'd11: dato_rom = {4'd0, 4'd2};
                7'd12: dato_rom = {4'd3, 4'd4};
                7'd13: dato_rom = {4'd6, 4'd4};
                7'd14: dato_rom = {4'd1, 4'd6};
                7'd15: dato_rom = {4'd2, 4'd2};
                7'd16: dato_rom = {4'd3, 4'd12};
                7'd17: dato_rom = {4'd0, 4'd4};
                7'd18: dato_rom = {4'd4, 4'd3};
                7'd19: dato_rom = {4'd0, 4'd1};
                7'd20: dato_rom = {4'd4, 4'd3};
                7'd21: dato_rom = {4'd0, 4'd1};
                7'd22: dato_rom = {4'd4, 4'd5};
                7'd23: dato_rom = {4'd0, 4'd1};
                7'd24: dato_rom = {4'd4, 4'd2};
                7'd25: dato_rom = {4'd4, 4'd3};
                7'd26: dato_rom = {4'd0, 4'd1};
                7'd27: dato_rom = {4'd3, 4'd3};
                7'd28: dato_rom = {4'd0, 4'd1};
                7'd29: dato_rom = {4'd3, 4'd3};
                7'd30: dato_rom = {4'd0, 4'd1};
                7'd31: dato_rom = {4'd3, 4'd2};
                7'd32: dato_rom = {4'd0, 4'd1};
                7'd33: dato_rom = {4'd3, 4'd2};
                7'd34: dato_rom = {4'd6, 4'd3};
                7'd35: dato_rom = {4'd0, 4'd1};
                7'd36: dato_rom = {4'd6, 4'd4};
                7'd37: dato_rom = {4'd4, 4'd4};
                7'd38: dato_rom = {4'd2, 4'd4};
                7'd39: dato_rom = {4'd1, 4'd12};
                7'd40: dato_rom = {4'd0, 4'd8};
                default: dato_rom = 8'hFF;
            endcase
        end else begin
            // --- CANCIÓN 2: WE WISH YOU A MERRY CHRISTMAS ---
            case (dir_rom)
                7'd0:  dato_rom = {4'd2, 4'd4};
                7'd1:  dato_rom = {4'd6, 4'd4};
                7'd2:  dato_rom = {4'd6, 4'd2};
                7'd3:  dato_rom = {4'd7, 4'd2};
                7'd4:  dato_rom = {4'd6, 4'd2};
                7'd5:  dato_rom = {4'd5, 4'd2};
                7'd6:  dato_rom = {4'd3, 4'd3};
                7'd7:  dato_rom = {4'd0, 4'd1};
                7'd8:  dato_rom = {4'd3, 4'd4};
                7'd9:  dato_rom = {4'd3, 4'd4};
                7'd10: dato_rom = {4'd7, 4'd4};
                7'd11: dato_rom = {4'd7, 4'd2};
                7'd12: dato_rom = {4'd8, 4'd2};
                7'd13: dato_rom = {4'd7, 4'd2};
                7'd14: dato_rom = {4'd6, 4'd2};
                7'd15: dato_rom = {4'd5, 4'd4};
                7'd16: dato_rom = {4'd2, 4'd4};
                7'd17: dato_rom = {4'd2, 4'd4};
                7'd18: dato_rom = {4'd8, 4'd4};
                7'd19: dato_rom = {4'd8, 4'd2};
                7'd20: dato_rom = {4'd9, 4'd2};
                7'd21: dato_rom = {4'd8, 4'd2};
                7'd22: dato_rom = {4'd7, 4'd2};
                7'd23: dato_rom = {4'd6, 4'd4};
                7'd24: dato_rom = {4'd3, 4'd4};
                7'd25: dato_rom = {4'd2, 4'd2};
                7'd26: dato_rom = {4'd2, 4'd2};
                7'd27: dato_rom = {4'd3, 4'd4};
                7'd28: dato_rom = {4'd7, 4'd4};
                7'd29: dato_rom = {4'd5, 4'd4};
                7'd30: dato_rom = {4'd6, 4'd12};
                7'd31: dato_rom = {4'd0, 4'd8};
                default: dato_rom = 8'hFF;
            endcase
        end
    end

endmodule