# Quick xezim tutorial: 8-bit adder

xezim is an open-source SystemVerilog simulator written in Rust
(repository: https://github.com/aionhw/xezim). Its main appeal is that it does
everything in a single command: it preprocesses, elaborates and simulates, with
no separate compile steps like ModelSim/Questa.

In this tutorial we will:

1. Install xezim.
2. Simulate the `sum_8_bits` adder with its testbench.
3. Generate a waveform file and view it in GTKWave (or Surfer).

Files for this tutorial (in the same folder):

- `sum_8_bits.sv`: the model (unchanged).
- `test_sum_8_bits.sv`: your testbench with three additions, marked with the comment `Añadido` ("added").

---

## 1. Install xezim

xezim is built from source. You need Rust **1.100 or later** (required by its
`Cargo.toml`).

```bash
# If you don't have Rust: https://rustup.rs
rustup toolchain install stable      # or: rustup update
rustc --version                      # must be >= 1.100

git clone https://github.com/aionhw/xezim.git
cd xezim
cargo build --release                # takes a few minutes the first time
```

The executable ends up in `xezim/target/release/xezim`. To use it from anywhere,
add it to your PATH or copy it:

```bash
cp target/release/xezim ~/.local/bin/    # or any folder on your PATH
xezim --version
```

To view the waveforms, install a VCD viewer:

- **GTKWave**: `sudo apt install gtkwave` (Linux), `brew install --cask gtkwave` (macOS).
- **Surfer** (a modern alternative, also runs in the browser): https://surfer-project.org

---

## 2. Changes to the testbench

Your testbench works as is, but it doesn't produce waveforms. For that you need
the standard system tasks `$dumpfile` / `$dumpvars` (IEEE 1800, §21.7):

```systemverilog
initial begin
    $dumpfile("sum_8_bits.vcd");      // waveform file name
    $dumpvars(0, test_sum_8_bits);    // 0 = all hierarchy levels
end
```

I also added two optional but useful things:

- A `$monitor` that prints to the console every time a signal changes.
- A `$finish` at the end of the `initial` block, so the simulation ends
  explicitly at T = 4000 ns and the VCD is closed cleanly. (Without it the
  simulation also ends, because no events remain, but this is clearer.)

---

## 3. Simulate

From the folder containing the two `.sv` files:

```bash
xezim --wave sum_8_bits.sv test_sum_8_bits.sv
```

What each part does:

| Part | Meaning |
|---|---|
| `sum_8_bits.sv test_sum_8_bits.sv` | The source files. Order doesn't matter. |
| `--wave` | **Required for waveforms.** xezim doesn't enable `$dumpfile`/`$dumpvars` unless you ask for it (without this option it warns once and produces nothing). |

xezim detects the top module by itself (`test_sum_8_bits`, because nothing
instantiates it). If you want to name it explicitly, add `-s test_sum_8_bits`.

### Expected console output

The `$monitor` uses `$realtime`, which is expressed in the module's time unit
(`timeunit 10ns`), so `t=100` means 1000 ns:

```text
t=0  A=0  B=0  ->  S=0  C_out=0
t=100  A=27  B=12  ->  S=39  C_out=0
t=200  A=103  B=9  ->  S=112  C_out=0
t=300  A=173  B=200  ->  S=117  C_out=1
```

Hand check of the last case: 173 + 200 = 373, which doesn't fit in 8 bits.
373 − 256 = 117 in `S`, and bit 8 (256) comes out on `C_out = 1`.

After the simulation you'll have the file `sum_8_bits.vcd` in the folder.

---

## 4. View the waveforms

```bash
gtkwave sum_8_bits.vcd
# or
surfer sum_8_bits.vcd
```

In GTKWave:

1. In the **SST** panel (top left), expand `test_sum_8_bits`.
   You'll also see `dut` inside it, with the adder's signals.
2. Select `A`, `B`, `S` and `C_out` and click **Append** (or drag them into the wave panel).
3. Click **Zoom Fit** (magnifier-with-square icon) to see the full 4000 ns.
4. Buses are shown in hexadecimal by default. To see them in decimal:
   select the signals, right-click → **Data Format → Decimal**.

What you should see:

| Interval | A | B | S | C_out |
|---|---|---|---|---|
| 0 – 1000 ns | 0 | 0 | 0 | 0 |
| 1000 – 2000 ns | 27 | 12 | 39 | 0 |
| 2000 – 3000 ns | 103 | 9 | 112 | 0 |
| 3000 – 4000 ns | 173 | 200 | 117 | 1 |

Notice that `S` and `C_out` change at the same instant as `A` and `B`:
the model is purely combinational (`always_comb`) and has no delays.

---

## 5. Useful variants

**FST format instead of VCD** (binary, much smaller for large designs; it
doesn't need `$dumpfile`/`$dumpvars` in the code):

```bash
xezim --fst sum_8_bits.fst sum_8_bits.sv test_sum_8_bits.sv
gtkwave sum_8_bits.fst
```

With `--fst-scope test_sum_8_bits.dut` you dump only the DUT's signals.

**Save the output to a log:**

```bash
xezim --wave -l sim.log sum_8_bits.sv test_sum_8_bits.sv
```

**See which time unit each module ended up with** (useful here, because
`sum_8_bits` doesn't declare a `timeunit` and the testbench does):

```bash
xezim --dump-timescales sum_8_bits.sv test_sum_8_bits.sv
```

**Time limit:** by default xezim stops at 100 ms of simulated time. If a
testbench without `$finish` had an endless clock, use `--max-time 5us`, for example.

---

## Summary

```bash
xezim --wave sum_8_bits.sv test_sum_8_bits.sv   # simulates and generates sum_8_bits.vcd
gtkwave sum_8_bits.vcd                          # opens the waveforms
```

References: the README, `docs/user-guide.md` (*Waveforms* section) and
`docs/command-line.md` in the xezim repository.
