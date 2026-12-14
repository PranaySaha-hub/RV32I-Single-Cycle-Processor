`timescale 1ns/1ps
module WBsel (
    input wire [31:0] DATAmem,
    input wire [31:0] ALU_out,
    input wire [31:0] PCplus,
    output reg [31:0] sel,
    input wire [6:0] opcode,
    input wire [31:0] PCimm
);
    always @(*) begin
    case (opcode) 
     7'b1101111 : sel=PCplus; // jal 
     7'b1100111 : sel = PCplus; // jalr
     7'b0100011 : sel=DATAmem ; // store
     7'b0000011 : sel=DATAmem ; // load 
     7'b0010111 : sel=PCimm; //auipc
     default : sel=ALU_out; // alu output 
    endcase
    end
endmodule
