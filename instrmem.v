`timescale 1ns/1ps
module instrmem(
    input wire [31:0] addr,
    output wire [31:0] instr
);
    reg [31:0] mem [0:255];

    initial $readmemh("C:/Users/Pranay/SingleCycleRISCVProcessor/SingleCycleRISCVProcessor.srcs/sources_1/new/prog.hex",mem);
    assign instr=mem[addr[31:2]]; 
endmodule
