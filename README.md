# RV32I Single-Cycle RISC-V Processor
 
A single-cycle RISC-V (RV32I) processor written in Verilog. Every instruction finishes in one clock cycle.
 
## Datapath
![image alt](https://github.com/PranaySaha-hub/RV32I-Single-Cycle-Processor/blob/d7bf930f3b18d78fafcf959b37b1822726179512/datapath.png)

 
## Supported instructions
 
- **R-type:** add, sub, sll, slt, sltu, xor, srl, sra, or, and
- **I-type:** addi, slti, sltiu, xori, ori, andi, slli, srli, srai
- **Memory:** lw, sw
- **Branches:** beq, bne, blt, bge, bltu, bgeu
- **Jump:** jal
 
## Files
 
| File | Description |
| --- | --- |
| `topmodule.v` | Top level, connects all blocks |
| `PC.v` | Program counter, PC + 4 and branch/jump target |
| `instrmem.v` | Instruction memory, loaded from `prog.hex` |
| `instructionregister.v` | Splits the instruction into its fields |
| `immediategen.v` | Builds the 32-bit immediate (I, S, B, U, J) |
| `registerfile.v` | 32 registers, x0 always 0 |
| `ALUsrc.v` | Picks register or immediate for the ALU |
| `alu.v` | ALU and branch compare |
| `datamem.v` | Data memory |
| `WBsel.v` | Picks what gets written back |
| `riscv_tb.sv`, `tb_full.sv` | Testbenches |
| `prog.hex`, `prog_full.hex` | Test programs |
 
## Run it
 
```bash
iverilog -g2012 -o sim riscv_tb.sv topmodule.v PC.v instrmem.v instructionregister.v immediategen.v registerfile.v ALUsrc.v alu.v datamem.v WBsel.v
vvp sim
```
 
Expected output: `x1=5 x2=7 x3=12`
 
In Vivado, add the files as sources and run Behavioral Simulation.
 
## Tests
 
- `prog.hex`: `addi` and `add`
- `prog_full.hex`: 17 instructions covering arithmetic, shifts, `lw`/`sw`, branches (including a loop) and `jal`. Prints `ALL PASS` with `tb_full.sv`.
 
## Future work
 
- [ ] jalr, lui, auipc
- [ ] lb, lh, lbu, lhu, sb, sh
- [ ] Official riscv-tests (rv32ui)
- [ ] FPGA synthesis (LUTs, Fmax)
- [ ] 5-stage pipeline
 
## References
 
- Harris and Harris, *Digital Design and Computer Architecture: RISC-V Edition*
- Patterson and Hennessy, *Computer Organization and Design: RISC-V Edition*
 
