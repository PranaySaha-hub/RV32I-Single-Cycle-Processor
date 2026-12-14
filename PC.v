`timescale 1ns/1ps // CHANGED: fixed `timsescale typo
module PC(
    input wire clk,
    input wire rst,
    input wire [31:0] immediate, // CHANGED: [11:0] -> [31:0]
    input wire [6:0]opcode,
    input wire BR,
    output reg [31:0] nextprgm,
    output wire [31:0] PCplus4
);
    wire [31:0] prgm;
    wire is_branch = (opcode == 7'b1100011);
    wire is_jal = (opcode == 7'b1101111);
    wire take = (is_branch & BR) | is_jal;
    assign PCplus4 = nextprgm+4;
    always @(posedge clk) begin 
        if(rst) // CHANGED: removed ':' syntax error
        nextprgm<=0;
        else if(take) // PCselect // CHANGED: added else so reset wins
            nextprgm<= nextprgm + immediate ; // target address
        else 
            nextprgm<= nextprgm+4; // normal next program
    end
endmodule

