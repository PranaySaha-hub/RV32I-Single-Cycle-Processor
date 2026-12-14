`timescale 1ns/1ps
module riscv_tb;
    reg clk = 0, rst = 1;
    riscv_top uut (.clk(clk), .rst(rst));
    always #5 clk = ~clk;                   // 10 ns clock

    initial begin
        #12 rst = 0;                        // hold reset over the first edge
        #30;                                // three instructions
        $display("x1=%0d x2=%0d x3=%0d", uut.rf.regs[1], uut.rf.regs[2], uut.rf.regs[3]);
        $finish;
    end
endmodule