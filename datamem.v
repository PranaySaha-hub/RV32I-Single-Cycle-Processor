`timescale 1ns/1ps
module datamem (
    input wire clk,
    input wire [31:0] addr,
    input wire we,
    input wire [31:0] In,
    input wire [2:0] fct3, // ADDED: port used by riscv_top (unused here)
    output wire [31:0] out
);
    reg [31:0] mem [255:0];
    always @(posedge clk) begin 
    if (we) mem[addr/4] <= In; end
    assign out = mem[addr/4]; 
endmodule

