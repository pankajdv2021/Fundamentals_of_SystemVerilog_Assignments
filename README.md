# Fundamentals of SystemVerilog Assignments

SystemVerilog practice assignments (`Assignment_10` to `Assignment_18`). Each assignment is in its own folder to keep source files and build outputs separate.

## Tools & Environment

- **Simulator:** Verilator (`--binary --timing --trace-fst`)
- **Waveform viewer:** GTKWave (`.fst`)
- **Build:** GNU Make (root `Makefile`)
- **OS:** Ubuntu on WSL2 (Windows 11)
- **Editor:** VS Code (WSL + Verilog-HDL/SystemVerilog extensions)

## Setup (Ubuntu / WSL2)

Install the required packages:

```bash
sudo apt update
sudo apt install verilator gtkwave liblz4-dev z3 make
```

(`liblz4-dev` is needed for `--trace-fst` support in Verilator.)

## Usage

Clone the repo:

```bash
git clone [https://github.com/pankajdv2021/Fundamentals_of_SystemVerilog_Assignments.git](https://github.com/pankajdv2021/Fundamentals_of_SystemVerilog_Assignments.git)
cd Fundamentals_of_SystemVerilog_Assignments
```

Run `make help` to see all available build, simulation, and clean targets from the root `Makefile`:

```bash
make help
```

Generated files (`obj_dir`, `.fst` waveforms, and logs) are excluded via `.gitignore`.

## Copyright

Copyright (c) 2026 pankajdv2021. All rights reserved.

This repository is public for viewing and reference only. Do not copy, modify, or reuse the code without permission.
