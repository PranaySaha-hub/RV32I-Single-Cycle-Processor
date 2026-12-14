`timescale 1ns/1ps
module riscv_tb;
  reg clk = 0, rst = 1;
  riscv_top uut(.clk(clk), .rst(rst));
  always #5 clk = ~clk;

  initial begin
    #12 rst = 0;
    #300;
    $display("x1=%h x2=%h x3=%h x4=%h x5=%h", uut.rf.regs[1], uut.rf.regs[2], uut.rf.regs[3], uut.rf.regs[4], uut.rf.regs[5]);
    $display("x6=%h x7=%h x9=%h x10=%h x11=%h x12=%h x13=%h x14=%h", uut.rf.regs[6], uut.rf.regs[7], uut.rf.regs[9], uut.rf.regs[10], uut.rf.regs[11], uut.rf.regs[12], uut.rf.regs[13], uut.rf.regs[14]);
    $display("pc=%h", uut.pc);
    $finish;
  end
endmodule