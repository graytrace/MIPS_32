module mux2 #(parameter WIDTH = 8) (
    input wire[WIDTH-1:0] d0,
    input wire[WIDTH-1:0] d1,
    input wire s,
    output reg[WIDTH-1:0] y
);

    always@(*) begin
        if(!s) begin
            y = d0;
        end
        else begin
            y = d1;
        end
    end
endmodule