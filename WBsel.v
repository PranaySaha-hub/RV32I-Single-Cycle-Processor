`timescale 1ns/1ps
module WBsel (
    input wire [31:0] DATAmem,
    input wire [31:0] ALU_out,
    input wire [31:0] PCplus,
    output reg [31:0] sel,
    input wire [6:0] opcode
);
    always @(*) begin
    case (opcode) 
     7'b1101111 : sel=PCplus; // jal // CHANGED: <= to =
     7'b0100011 : sel=DATAmem ; // store // CHANGED: <= to =
     7'b0000011 : sel=DATAmem ; // load // CHANGED: <= to =
     default : sel=ALU_out; // alu output // CHANGED: <= to =
    endcase
    end
endmodule
