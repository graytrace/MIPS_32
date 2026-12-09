module mux3 #(parameter WIDTH = 8) (
    input wire[WIDTH-1:0] d0,
    input wire[WIDTH-1:0] d1,
    input wire[WIDTH-1:0] d2,    
    input wire [1:0]s,
    output reg[WIDTH-1:0] y
);

    always@(*) begin
        if(s == 2'b10) begin
            y = d2;
        end
        else if(s == 2'b01) begin
            y = d1;
        end
        else begin
            y = d0;
        end
    end
endmodule