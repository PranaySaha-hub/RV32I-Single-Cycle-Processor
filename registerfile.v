`timescale 1ns / 1ps // ADDED
module RegFile(
    input  wire clk,
    input  wire we,        // RegWrite, from Control
    input  wire [4:0]  S1reg,     // rs1
    input  wire [4:0]  S2reg,     // rs2
    input  wire [4:0]  WBreg,     // rd
    input  wire [31:0] WBvalue,   // from WBsel
    output wire [31:0] S1val,
    output wire [31:0] S2val
    );
    
    reg [31:0] regs[31:0];

    // Start every register at zero so simulation doesn't show X's
    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1)
            regs[i] = 32'b0;
    end

    // Combinational reads; x0 always reads as zero
    assign S1val = (S1reg == 5'd0) ? 32'b0 : regs[S1reg]; // CHANGED: x0 reads 0
    assign S2val = (S2reg == 5'd0) ? 32'b0 : regs[S2reg]; // CHANGED: x0 reads 0

    // Synchronous write on the rising clock edge; writes to x0 are ignored
    always @(posedge clk) begin // CHANGED: was always @(*)
        if (we && (WBreg != 5'd0)) // CHANGED: skip writes to x0
            regs[WBreg] <= WBvalue;
    end
endmodule

