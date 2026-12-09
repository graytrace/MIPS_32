module hazard_unit(
    input wire [4:0] rsE, rtE,
    input wire [4:0] rsD, rtD,
    input wire [4:0] writeregE, writeregM, writeregW,
    input wire regwriteM, regwriteW, regwriteE,
    input wire memtoregE, memtoregM,
    input wire branchD,
    output reg [1:0] forwardAE, forwardBE,
    output wire forwardAD, forwardBD,
    output wire stallF, stallD, flushE
);
    wire lwstall;
    wire branchstall;

    always@(*) begin
        if(rsE != 0 && (rsE == writeregM) && regwriteM) begin
            forwardAE = 2'b10;
        end
        else if(rsE != 0 && (rsE == writeregW) && regwriteW) begin
            forwardAE = 2'b01;
        end
        else begin
            forwardAE = 2'b00;
        end

        if(rtE != 0 && (rtE == writeregM) && regwriteM) begin
            forwardBE = 2'b10;
        end
        else if(rtE != 0 && (rtE == writeregW) && regwriteW) begin
            forwardBE = 2'b01;
        end
        else begin
            forwardBE = 2'b00;
        end
    end

    assign forwardAD = (rsD != 0) && (rsD == writeregM) && regwriteM ;
    assign forwardBD = (rtD != 0) && (rtD == writeregM) && regwriteM ;

    assign lwstall = ((rsD == rtE)||(rtD == rtE)) && memtoregE;

    assign branchstall =  (branchD && regwriteE && (writeregE == rsD || writeregE == rtD)) || (branchD && memtoregM && (writeregM == rsD || writeregM == rtD));

    assign stallF = lwstall || branchstall;
    assign stallD = lwstall || branchstall;
    assign flushE = lwstall || branchstall;

endmodule
