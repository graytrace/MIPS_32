module reg_file(
    input clk,
    input en,
    input [4:0]ri1_sel,
    input [4:0]ri2_sel,
    input [4:0]rw_sel,
    input wire[31:0] rw,
    output wire[31:0] r1,
    output wire[31:0] r2
);
    reg [31:0] register [31:0];
    assign r1 = (r1_sel==0) ? 32'b0 : register[ri1_sel];
    assign r2 = (r2_sel==0) ? 32'b0 : register[ri2_sel];
    always @(negedge clk) begin
        if(en & (rw_sel != 0)) begin
            register[rw_sel] <= rw;
        end
    end
endmodule