module selector_cancion (
    input  wire clk,
    input  wire btn_cancion1,
    input  wire btn_cancion2,
    output reg  sel_cancion = 1'b0
);

    always @(posedge clk) begin
        if (!btn_cancion1)      sel_cancion <= 1'b0;
        else if (!btn_cancion2) sel_cancion <= 1'b1;
    end

endmodule