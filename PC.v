`timescale 1ns/1ps // CHANGED: fixed `timsescale typo
module PC(
    input wire clk,
    input wire rst,
    input wire [31:0] immediate, // CHANGED: [11:0] -> [31:0]
    input wire [6:0]opcode,
    input wire BR,
    input wire [31:0] ALU_out,
    output reg [31:0] nextprgm,
    output wire [31:0] PCplus4,
    output wire [31:0] PCimm
);
    wire [31:0] prgm;
    wire is_branch = (opcode == 7'b1100011);
    wire is_jal = (opcode == 7'b1101111);
    wire is_auipc = (opcode == 7'b0010111);
    wire take = (is_branch & BR) | is_jal;
    assign PCplus4 = nextprgm+4;
    assign PCimm = nextprgm+immediate;
    always @(posedge clk) begin 
        if(rst) 
        nextprgm<=0;
        else if (opcode == 7'b1100111)
            nextprgm <= { ALU_out[31:1], 1'b0 }; // jalr : to make sure nextprgm address is even as rs1+imm can be odd
        else if(take) 
            nextprgm<= nextprgm + immediate ; // target address
        
        else 
            nextprgm<= nextprgm+4; // normal next program
    end
endmodule

