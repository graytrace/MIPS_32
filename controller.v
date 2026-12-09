module controller(
    input wire [5:0] opD,
    input wire [5:0] functD,
    input wire [4:0] rsD, rtD,
    input wire [4:0] rsE, rtE,
    input wire [4:0] writeregE, writeregM, writeregW,
    input wire regwriteE, regwriteM, regwriteW,
    input wire memtoregE, memtoregM,
    output wire memtoregD, memwriteD, branchD,
    output wire alusrcD, regdstD, regwriteD,
    output wire [2:0] alucontrolD,
    output wire [1:0] forwardAE, forwardBE,
    output wire forwardAD, forwardBD,
    output wire stallF, stallD, flushE
);
    wire [1:0] aluopD;
    maindec md(
        .op(opD),
        .memtoreg(memtoregD),
        .regwrite(regwriteD),
        .memwrite(memwriteD),
        .branch(branchD),
        .alusrc(alusrcD),
        .regdst(regdstD),
        .aluop(aluopD)
    );

    aludec ad(
        .funct(functD),
        .aluop(aluopD),
        .alucontrol(alucontrolD)
    );

    hazard h(
        .rsE(rsE),
        .rtE(rtE),
        .rsD(rsD),
        .rtD(rtD),
        .writeregE(writeregE),
        .writeregM(writeregM), 
        .writeregW(writeregW),
        .regwriteM(regwriteM), 
        .regwriteW(regwriteW),
        .regwriteE(regwriteE),
        .memtoregE(memtoregE), 
        .memtoregM(memtoregM),
        .branchD(branchD),
        .forwardAE(forwardAE), 
        .forwardBE(forwardBE),
        .forwardAD(forwardAD), 
        .forwardBD(forwardBD),
        .stallF(stallF),
        .stallD(stallD),
        .flushE(flushE)
    );
endmodule