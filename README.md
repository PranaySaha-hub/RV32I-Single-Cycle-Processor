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
| `rtl/control.v` | Control unit: turns the opcode into RegWrite, MemWrite, ALUsrc, ALUop, WBsel, Branch, Jump, Jalr |
| `rtl/PC.v` | Program counter; next PC is PC + 4, PC + imm (branch, jal) or rs1 + imm (jalr) |
| `rtl/instrmem.v` | Instruction memory (4 KB) |
| `rtl/instructionregister.v` | Splits the instruction into its fields |
| `rtl/immediategen.v` | Builds the 32-bit immediate (I, S, B, U, J) |
| `rtl/registerfile.v` | 32 registers, x0 always 0 |
| `rtl/ALUsrc.v` | Picks rs2 or the immediate for the ALU |
| `rtl/alu.v` | ALU and branch compare |
| `rtl/datamem.v` | Data memory (1 KB) with byte, half-word and word access |
| `rtl/WBsel.v` | Picks what gets written to rd: ALU, memory, PC + 4 or PC + imm |
| `rtl/riscv_defines.vh` | Opcode, funct3, ALUop and WBsel names |
| `tb/tb_self.sv` | Self-checking testbench for the programs in `tests/` |
| `tb/tb_rv32ui.sv` | Testbench for the official rv32ui tests |
| `tests/` | Directed test programs with expected registers and memory |
| `rv32ui/` | Official rv32ui tests, built for this core (`rv32ui/env/` shows how) |
| `gen_random.py` | Generates random test programs and their expected results |
| `run_tests.py` | Runs a whole test folder and prints PASS/FAIL |

## Verification

| Tests | What they check | Result |
| --- | --- | --- |
| Official riscv-tests (rv32ui) | 41 tests from the RISC-V test suite (`fence_i` and `ma_data` excluded: no self-modifying code or trap support) | 41 / 41 pass |
| Directed tests (`tests/`) | arithmetic, shifts, loads and stores, branches with a loop, jal; lui, auipc, jalr with an odd target; byte and half-word loads and stores | 3 / 3 pass |
| Random tests (`gen_random.py`) | 200 random programs covering all 37 instructions, including branches, jumps and byte/half-word accesses, checked against a Python RV32I model | 200 / 200 pass |

The self-checking testbench runs each program until it reaches an end marker (`jal x0, 0`), with a timeout, then compares all 32 registers and all of data memory with the expected values and prints PASS or FAIL.

The rv32ui tests use a minimal test environment, since the core has no CSRs or `ecall`: a passing test sets x3 = 1, a failing one sets x3 to the failing test number. The test cases and expected values are the official ones.

## Run it

Needs [Icarus Verilog](https://bleyer.org/icarus/) and Python. From the repository folder:

```bash
python run_tests.py --rv32ui      # official rv32ui tests
python gen_random.py 200          # make 200 random tests in tests/random/
python run_tests.py               # directed + random tests
```

One test by hand:

```bash
iverilog -g2012 -I rtl -o sim rtl/*.v tb/tb_self.sv
vvp sim +TEST=tests/byte_half
```

## Future work

- [x] 5-stage pipeline: see [5-Stage-Pipelined-RV32I-RISCV-processor](https://github.com/PranaySaha-hub/5-Stage-Pipelined-RV32I-RISCV-processor)
- [ ] FPGA synthesis (LUTs, Fmax)
- [ ] Coverage measurement
- [ ] Compare against the Spike reference simulator

## References

- Harris and Harris, *Digital Design and Computer Architecture: RISC-V Edition*
- Patterson and Hennessy, *Computer Organization and Design: RISC-V Edition*
- [riscv-tests](https://github.com/riscv-software-src/riscv-tests)
