# 8-bit ALU


[![simulate](https://github.com/AlbertCircuitLab/alu8-verilog/actions/workflows/sim.yml/badge.svg)](https://github.com/AlbertCircuitLab/alu8-verilog/actions/workflows/sim.yml)


An 8-bit ALU written in Verilog and verified by simulation with Icarus Verilog. It takes two 8-bit operands `a` and `b` and a 3-bit operation code `op`, and produces an 8-bit result `y` plus two flags:

- `zero` is 1 when the result `y` is 0.
- `carry` is 1 when an addition overflows past 255 or a subtraction borrows (`a < b`). It is 0 for every other operation.

`zero` looks only at `y`, so `255 + 1` gives `y = 0` with both flags set.

## Operations

| op | operation | result |
|---|---|---|
| `000` | add | `{carry, y} = a + b` |
| `001` | subtract | `{carry, y} = a - b` |
| `010` | AND | `y = a & b` |
| `011` | OR | `y = a \| b` |
| `100` | XOR | `y = a ^ b` |
| `101` | shift left by 1 | `y = a << 1` |
| `110`, `111` | unused | `y = 0`, `carry = 0` |

## Ports

| port | direction | width | meaning |
|---|---|---|---|
| `a`, `b` | input | 8 | operands |
| `op` | input | 3 | operation code |
| `y` | output | 8 | result |
| `carry` | output | 1 | carry out (add) or borrow (subtract) |
| `zero` | output | 1 | 1 when `y` is 0 |

## How to run

Requires Icarus Verilog. GTKWave is optional, for viewing the waveform. On Windows, from the top folder of the repo in PowerShell:

```
.\run.bat
```

The script compiles and runs two testbenches. The first prints `PASS` when the design matches the reference model. The second writes `alu8_wave.vcd`, which you can open with:

```
gtkwave alu8_wave.vcd
```

## Verification

- `tb/tb_alu8.v` is a self-checking testbench. It tries every combination of `a`, `b` and `op` (8 + 8 + 3 = 19 bits, so 524,288 combinations) and compares `y`, `carry` and `zero` against a reference model written inside the testbench.
- Checks use `!==`, so an unknown (`X`) output counts as a mismatch instead of being skipped silently.
- Fault injection: with the subtract operation deliberately wired to the adder, the testbench flagged 65,280 of 524,288 combinations. The 256 that still pass are the cases with `b = 0`, where `a + b` and `a - b` are equal.
- With the correct design, the testbench prints `PASS`.

## Waveform

![ALU waveform](docs/alu8_waveform.png)

A short demo testbench (`tb/tb_alu8_wave.v`) applies eight hand-picked operations. Two frames are worth a look:

- At 20 ns, `255 + 1` gives `y = 00` with both `zero` and `carry` high.
- At 40 ns, `3 - 5` gives `y = FE` (254) and `carry` goes high. That is the borrow.

## Files

- `rtl/alu8.v`: the ALU design
- `tb/tb_alu8.v`: the exhaustive self-checking testbench
- `tb/tb_alu8_wave.v`: the short testbench that records the waveform
- `docs/alu8_waveform.png`: the waveform screenshot
- `run.bat`: builds and runs both testbenches

## Status

Verified by simulation only (Icarus Verilog). The design has not been synthesized or run on an FPGA.