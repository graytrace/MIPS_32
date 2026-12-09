module maindec(
    input [5:0]op,
    output reg memtoreg,
    output reg regwrite,
    output reg memwrite,
    output reg branch,
    output reg alusrc,
    output reg regdst,
    output reg[1:0] aluop
);
    always@(*) begin
        case(op)
            6'b000000 : begin
                memtoreg = 0;
                regwrite = 1;
                memwrite = 0;
                branch = 0;
                alusrc = 0;
                regdst = 1;
                aluop = 2'b10;
            end
            6'b100011 : begin
                memtoreg = 1;
                regwrite = 1;
                memwrite = 0;
                branch = 0;
                alusrc = 1;
                regdst = 0;
                aluop = 2'b00;
            end
            6'b101011 : begin
                memtoreg = 0;
                regwrite = 0;
                memwrite = 1;
                branch = 0;
                alusrc = 1;
                regdst = 0;
                aluop = 2'b00;
            end
            6'b000100 : begin
                memtoreg = 0;
                regwrite = 0;
                memwrite = 0;
                branch = 1;
                alusrc = 0;
                regdst = 0;
                aluop = 2'b01;
            end
            default : begin
                memtoreg = 0;
                regwrite = 0;
                memwrite = 0;
                branch = 0;
                alusrc = 0;
                regdst = 0;
                aluop = 2'b00;
            end
        endcase
    end
endmodule
