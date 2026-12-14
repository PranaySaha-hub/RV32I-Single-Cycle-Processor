`timescale 1ns/1ps
module riscv_top(
    input wire clk,
    input wire rst
);

    wire [31:0] pc, pc_plus4, instr, imm;
    wire [6:0]  opcode, fct7;
    wire [4:0]  rd, rs1, rs2;
    wire [2:0]  fct3;
    wire [31:0] S1val, S2val, alu_b, alu_out, mem_out, wb_value;
    wire BR;
    wire [31:0] pc_imm;                                                // ADDED: auipc value

    wire RegWrite = (opcode != 7'b0100011) && (opcode != 7'b1100011);  // not store, not branch
    wire MemWrite = (opcode == 7'b0100011);                            // store

    // blocks
    PC       pc_u (.clk(clk), .rst(rst), .immediate(imm), .opcode(opcode), .BR(BR),
                   .nextprgm(pc), .PCplus4(pc_plus4),
                   .PCimm(pc_imm), .ALU_out(alu_out));                 // ADDED
    instrmem imem (.addr(pc), .instr(instr));
    IR       ir   (.instr(instr), .opcode(opcode), .rd(rd), .fct3(fct3),
                   .rs1(rs1), .rs2(rs2), .fct7(fct7));
    immgen   immg (.instr(instr), .imm(imm));
    RegFile  rf   (.clk(clk), .we(RegWrite), .S1reg(rs1), .S2reg(rs2),
                   .WBreg(rd), .WBvalue(wb_value), .S1val(S1val), .S2val(S2val));
    ALUsrc   asrc (.S2val(S2val), .imm(imm), .opcode(opcode), .out(alu_b));
    ALU      alu  (.clk(clk), .opcode(opcode), .fnct3(fct3), .funct7(fct7),
                   .S1(S1val), .S2(alu_b), .out(alu_out), .BR(BR));
    datamem  dmem (.clk(clk), .addr(alu_out), .we(MemWrite), .In(S2val),
                   .fct3(fct3), .out(mem_out));
    WBsel    wbs  (.DATAmem(mem_out), .ALU_out(alu_out), .PCplus(pc_plus4),
                   .PCimm(pc_imm),                                     // ADDED
                   .opcode(opcode), .sel(wb_value));
endmodule