`timescale 1ns/1ps
module PC(
    input wire clk,
    input wire rst,
    input wire [31:0] immediate,
    input wire Branch, // from control: branch instruction
    input wire Jump, // from control: jal
    input wire Jalr, // from control: jalr
    input wire BR, // from ALU: branch condition true
    input wire [31:0] ALU_out,
    output reg [31:0] nextprgm,
    output wire [31:0] PCplus4,
    output wire [31:0] PCimm
);
    wire take = (Branch & BR) | Jump;
    assign PCplus4 = nextprgm+4;
    assign PCimm = nextprgm+immediate;
    always @(posedge clk) begin
        if(rst)
        nextprgm<=0;
        else if (Jalr)
            nextprgm <= { ALU_out[31:1], 1'b0 }; // jalr : to make sure nextprgm address is even as rs1+imm can be odd
        else if(take)
            nextprgm<= nextprgm + immediate ; // target address

        else
            nextprgm<= nextprgm+4; // normal next program
    end
endmodule
