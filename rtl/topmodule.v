`timescale 1ns/1ps
module riscv_top(
    input wire clk,
    input wire rst
);

    wire [31:0] pc, pc_plus4, instr, imm;
    wire [6:0] opcode, fct7;
    wire [4:0] rd, rs1, rs2;
    wire [2:0] fct3;
    wire [31:0] S1val, S2val, alu_b, alu_out, mem_out, wb_value;
    wire BR;
    wire [31:0] pc_imm;

    // control signals
    wire RegWrite, MemWrite, alu_src, Branch, Jump, Jalr;
    wire [1:0] alu_op, wb_sel;

    // blocks
    control ctrl (.opcode(opcode), .RegWrite(RegWrite), .MemWrite(MemWrite),
        .ALUsrc(alu_src), .ALUop(alu_op), .WBsel(wb_sel),
        .Branch(Branch), .Jump(Jump), .Jalr(Jalr));
    PC pc_u (.clk(clk), .rst(rst), .immediate(imm),
        .Branch(Branch), .Jump(Jump), .Jalr(Jalr), .BR(BR),
        .nextprgm(pc), .PCplus4(pc_plus4),
        .PCimm(pc_imm), .ALU_out(alu_out));
    instrmem imem (.addr(pc), .instr(instr));
    IR ir (.instr(instr), .opcode(opcode), .rd(rd), .fct3(fct3),
        .rs1(rs1), .rs2(rs2), .fct7(fct7));
    immgen immg (.instr(instr), .imm(imm));
    RegFile rf (.clk(clk), .we(RegWrite), .S1reg(rs1), .S2reg(rs2),
        .WBreg(rd), .WBvalue(wb_value), .S1val(S1val), .S2val(S2val));
    ALUsrc asrc (.S2val(S2val), .imm(imm), .sel(alu_src), .out(alu_b));
    ALU alu (.clk(clk), .ALUop(alu_op), .fnct3(fct3), .funct7(fct7),
        .S1(S1val), .S2(alu_b), .out(alu_out), .BR(BR));
    datamem dmem (.clk(clk), .addr(alu_out), .we(MemWrite), .In(S2val),
        .fct3(fct3), .out(mem_out));
    WBsel wbs (.DATAmem(mem_out), .ALU_out(alu_out), .PCplus(pc_plus4),
        .PCimm(pc_imm), .wbsel(wb_sel), .sel(wb_value));
endmodule
