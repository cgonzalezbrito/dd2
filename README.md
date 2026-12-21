# DD2

Notes and examples from my SystemVerilog course (Digital Design 2).

> Work in progress: more docs and examples will be added over time.

## Contents

### Docs (`docs/dd2/`)

Class notes, written as an Obsidian vault:

- `SystemVerilog.md`: introduction and entry point to the rest of the notes.
- `Data Types.md`: SystemVerilog data types and literals.
- `Operators.md`: arithmetic, logic, bitwise, shift and comparison operators.
- `Modeling.md`: combinational modeling with `always_comb`.
- `TUTORIAL_en.md`: quick tutorial on simulating a design with the
  [xezim](https://github.com/aionhw/xezim) simulator and viewing waveforms.

### Examples (`examples/`)

- `sum_8_bits/`: 8-bit adder with carry out.
  - `sum8_bits.sv`: the design.
  - `tb_sum8_bits.sv`: testbench that applies a few additions and dumps waveforms.
  - `sum_8_bits.vcd`: simulation waveform output.

## Running the example

With xezim installed (see `docs/dd2/TUTORIAL_en.md`):

```bash
cd examples/sum_8_bits
xezim --wave sum8_bits.sv tb_sum8_bits.sv
gtkwave sum_8_bits.vcd
```
