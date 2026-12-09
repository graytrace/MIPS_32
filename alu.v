module alu(
    input wire[31:0]a,
    input wire[31:0]b,
    input wire[2:0]op,
    output reg[31:0]out
);
    always@(*) begin
        case(op)
            3'b000 : out = a & b;
            3'b001 : out = a|b;
            3'b010 : out = a + b;
            3'b110 : out = a - b;
            3'b111 : out = ($signed(a)<$signed(b)) ? 32'b1 : 32'b0;
            default : out <= 32'b0;
        endcase
    end
endmodule