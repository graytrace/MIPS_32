module flopenr_clr #(parameter WIDTH = 32)(
    input rst,
    input clk,
    input clr,
    input en,
    input wire[WIDTH-1:0] d,
    output reg[WIDTH-1:0] q
);
    always@(posedge clk) begin
        if(rst) begin
            q <= 0;
        end
        else if(clr) begin
            q <= 0;
        end
        else if(en) begin
            q <= d;
        end
    end
endmodule