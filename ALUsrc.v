`timescale 1ns/1ps
module ALUsrc (
    input  wire [31:0] S2val,
    input  wire [31:0] imm,
    input  wire [6:0]  opcode,
    output wire [31:0] out
);
    // use S2val for R-type and branches, the immediate for everything else
    wire use_imm = (opcode != 7'b0110011) && (opcode != 7'b1100011);
    assign out = use_imm ? imm : S2val;
endmodule