`timescale 1ns/1ps
// Testbench for the riscv-tests rv32ui suite
//  - loads <test>.hex into instruction memory and <test>.data.hex into data memory
//  - runs until the end marker (jal x0, 0 = 0000006f, the pass/fail loop)
//  - gp (x3) = 1 -> PASS, gp = (n << 1) | 1 -> FAIL in test case n
// Usage: +TEST=rv32ui/add   loads add.hex (code) and add.data (initial data memory)  
module tb_rv32ui;
  reg clk = 0, rst = 1;
  riscv_top uut (.clk(clk), .rst(rst));
  always #5 clk = ~clk;

  localparam MAX_CYCLES = 100000;
  reg [8*200-1:0] test;
  reg [31:0] gp;
  integer i, cycles;

  initial begin
    if (!$value$plusargs("TEST=%s", test)) begin
      $display("FAIL: no +TEST=<path> given"); $finish;
    end
    for (i = 0; i < 32;  i = i + 1) uut.rf.regs[i] = 0;
    for (i = 0; i < 256; i = i + 1) uut.dmem.mem[i] = 0;
    #1;                                              // after instrmem's own $readmemh
    for (i = 0; i < 1024; i = i + 1) uut.imem.mem[i] = 0;
    $readmemh({test, ".hex"},      uut.imem.mem);
    $readmemh({test, ".data.hex"}, uut.dmem.mem);

    repeat (3) @(posedge clk);
    #1 rst = 0;

    cycles = 0;
    while (uut.instr !== 32'h0000006f && cycles < MAX_CYCLES) begin
      @(posedge clk); #1;
      cycles = cycles + 1;
    end

    gp = uut.rf.regs[3];
    if (cycles >= MAX_CYCLES)
      $display("FAIL: %0s timeout after %0d cycles (pc = %h, gp = %h)", test, cycles, uut.pc, gp);
    else if (gp === 32'd1)
      $display("PASS: %0s (%0d cycles)", test, cycles);
    else if (gp[0] === 1'b1)
      $display("FAIL: %0s test case %0d failed (pc = %h)", test, gp >> 1, uut.pc);
    else
      $display("FAIL: %0s gp = %h at end marker (pc = %h)", test, gp, uut.pc);
    $finish;
  end
endmodule
