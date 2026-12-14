# RV32I Single-Cycle RISC-V Processor

A single-cycle RISC-V processor written in Verilog. It supports all 37 RV32I base instructions, and every instruction finishes in one clock cycle.

## Datapath
![image alt](https://github.com/PranaySaha-hub/RV32I-Single-Cycle-Processor/blob/e14be9560f6aa044a7a0e636317b4d4192a00114/datapath.png)

## Supported instructions

| Type | Instructions |
| --- | --- |
| R-type | add, sub, sll, slt, sltu, xor, srl, sra, or, and |
| I-type ALU | addi, slti, sltiu, xori, ori, andi, slli, srli, srai |
| Loads | lb, lh, lw, lbu, lhu |
| Stores | sb, sh, sw |
| Branches | beq, bne, blt, bge, bltu, bgeu |
| Jumps | jal, jalr |
| Upper immediate | lui, auipc |

`fence`, `ecall` and `ebreak` are not implemented.

## Files

| File | Description |
| --- | --- |
| `rtl/topmodule.v` | Top level, connects all blocks |
| `rtl/PC.v` | Program counter; next PC is PC + 4, PC + imm (branch, jal) or rs1 + imm (jalr) |
| `rtl/instrmem.v` | Instruction memory, loaded from `prog.hex` |
| `rtl/instructionregister.v` | Splits the instruction into its fields |
| `rtl/immediategen.v` | Builds the 32-bit immediate (I, S, B, U, J) |
| `rtl/registerfile.v` | 32 registers, x0 always 0 |
| `rtl/ALUsrc.v` | Picks rs2 or the immediate for the ALU |
| `rtl/alu.v` | ALU and branch compare |
| `rtl/datamem.v` | Data memory with byte, half-word and word access |
| `rtl/WBsel.v` | Picks what gets written to rd: ALU, memory, PC + 4 or PC + imm |
| `tb/` | Testbenches |
| `tests/` | Test programs (hex) |

## Run it

The instruction memory loads `prog.hex`, so copy the test you want to run first:

```bash
cp tests/byte_half.hex prog.hex
iverilog -g2012 -o sim tb/riscv_tb.sv rtl/*.v
vvp sim
```

In Vivado, add `rtl/` as design sources and `tb/` as simulation sources, put `prog.hex` in the simulation folder, and run Behavioral Simulation.

## Tests
 
The design was tested in simulation with three programs, each loaded into `prog.hex` in turn:
 
| Program | Covers | Result |
| --- | --- | --- |
| Base test | arithmetic, shifts, lw/sw, branches (with a loop), jal | all registers correct |
| Upper/jump test | lui, auipc, jalr (including an odd target), a function call and return | all registers correct, ends at `pc=00000048` |
| Byte/half test (current `prog.hex`) | lb, lh, lbu, lhu, sb, sh | `x3=ffffffaa x4=000000aa x5=ffff8899 x6=00008899 x10=112211bb` |
 
## Future work

- [ ] Official riscv-tests (rv32ui)
- [ ] FPGA synthesis (LUTs, Fmax)
- [ ] 5-stage pipeline

## References

- Harris and Harris, *Digital Design and Computer Architecture: RISC-V Edition*
- Patterson and Hennessy, *Computer Organization and Design: RISC-V Edition*
